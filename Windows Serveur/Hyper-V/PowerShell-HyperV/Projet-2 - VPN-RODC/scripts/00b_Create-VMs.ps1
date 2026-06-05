# ============================================================
#  00b_Create-VMs.ps1
#  Crée les VMs du lab inter-sites depuis le CSV.
#  S'exécute LOCALEMENT sur l'hôte Hyper-V (via Invoke-Command)
#
#  -Reconcile : supprime les VMs présentes sur l'hôte mais
#               absentes du CSV (desired state). Demande
#               confirmation avant chaque suppression.
# ============================================================

param(
    [string]$CsvPath = "C:\HYPER-V\VMs.csv",
    [string]$IsoWinSrv2019 = "C:\Binaires\ISO\Windows_Server_2019.iso",
    [string]$IsoOPNsense   = "C:\Binaires\ISO\OPNsense.iso",
    [string]$IsoWin11      = "C:\Binaires\ISO\Win11_25H2_EnglishInternational_x64_v2.iso",
    [switch]$Reconcile
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Convert-MemoryString ([string]$Value) {
    if ($Value -match "^(\d+)GB$") { return [int64]$Matches[1] * 1GB }
    if ($Value -match "^(\d+)MB$") { return [int64]$Matches[1] * 1MB }
    throw "Format mémoire inconnu : '$Value'"
}

function Get-IsoForVM ([string]$OS) {
    switch -Wildcard ($OS) {
        "WIN2019*"  { return $IsoWinSrv2019 }
        "OPNsense*" { return $IsoOPNsense }
        "WIN11*"    { return $IsoWin11 }
        default     { return "" }
    }
}

$data    = Import-Csv -Path $CsvPath
$vmNames = $data | Where-Object { $_.VMName -ne "" -and $_.VMPath -ne "" } |
           Select-Object -ExpandProperty VMName -Unique

Write-Host "`n=== Création des VM — Lab AD Inter-Sites ===" -ForegroundColor Cyan
Write-Host "  Source CSV : $CsvPath" -ForegroundColor Gray
Write-Host "  VMs à créer : $($vmNames -join ', ')" -ForegroundColor Gray

foreach ($vmName in $vmNames) {

    $rows = $data | Where-Object { $_.VMName -eq $vmName }
    $main = $rows | Where-Object { $_.VMPath -ne "" -and $_.VMGeneration -ne "" } | Select-Object -First 1

    Write-Host "`n--- $vmName ($($main.ROLES)) ---" -ForegroundColor Cyan

    # Idempotence — si VM existe, mettre à jour la config
    if (Get-VM -Name $vmName -ErrorAction SilentlyContinue) {
        Write-Host "  [EXISTS] VM déjà présente — vérification de la configuration..." -ForegroundColor Yellow
        $existingVM = Get-VM -Name $vmName
        $updated = $false

        # ── Processeurs ──────────────────────────────────────
        $wantedCpu = [int]$main.ProcessorCount
        $currentCpu = (Get-VMProcessor -VMName $vmName).Count
        if ($currentCpu -ne $wantedCpu) {
            Set-VMProcessor -VMName $vmName -Count $wantedCpu
            Write-Host "    [UPD] CPU : $currentCpu → $wantedCpu" -ForegroundColor Green
            $updated = $true
        }

        # ── Mémoire startup ──────────────────────────────────
        $wantedStartup = Convert-MemoryString $main.MemoryStartupBytes
        if ($existingVM.MemoryStartup -ne $wantedStartup) {
            Set-VMMemory -VMName $vmName -StartupBytes $wantedStartup
            Write-Host "    [UPD] RAM Startup : $([math]::Round($existingVM.MemoryStartup/1GB,1))GB → $($main.MemoryStartupBytes)" -ForegroundColor Green
            $updated = $true
        }

        # ── Mémoire dynamique ────────────────────────────────
        if ($main.DynamicMemoryEnabled -eq "true") {
            $mem = Get-VMMemory -VMName $vmName
            $wantedMin = Convert-MemoryString $main.MemoryMinimumBytes
            $wantedMax = Convert-MemoryString $main.MemoryMaximumBytes

            if (-not $mem.DynamicMemoryEnabled) {
                Set-VMMemory -VMName $vmName -DynamicMemoryEnabled $true `
                    -MinimumBytes $wantedMin -MaximumBytes $wantedMax
                Write-Host "    [UPD] Mémoire dynamique activée ($($main.MemoryMinimumBytes)–$($main.MemoryMaximumBytes))" -ForegroundColor Green
                $updated = $true
            } else {
                if ($mem.Minimum -ne $wantedMin -or $mem.Maximum -ne $wantedMax) {
                    Set-VMMemory -VMName $vmName `
                        -MinimumBytes $wantedMin -MaximumBytes $wantedMax
                    Write-Host "    [UPD] RAM dynamique : Min=$($main.MemoryMinimumBytes) Max=$($main.MemoryMaximumBytes)" -ForegroundColor Green
                    $updated = $true
                }
            }
        }

        # ── Paramètres VM (start/stop actions) ───────────────
        $wantedStartAction = $main.AutomaticStartAction
        $wantedStopAction  = $main.AutomaticStopAction
        $wantedStartDelay  = [int]$main.AutomaticStartDelay
        $wantedCheckpoints = [System.Convert]::ToBoolean($main.AutomaticCheckpointsEnabled)

        if ($existingVM.AutomaticStartAction -ne $wantedStartAction -or
            $existingVM.AutomaticStopAction  -ne $wantedStopAction -or
            $existingVM.AutomaticStartDelay  -ne $wantedStartDelay -or
            $existingVM.AutomaticCheckpointsEnabled -ne $wantedCheckpoints) {
            Set-VM -Name $vmName `
                -AutomaticStartAction $wantedStartAction `
                -AutomaticStartDelay  $wantedStartDelay `
                -AutomaticStopAction  $wantedStopAction `
                -AutomaticCheckpointsEnabled $wantedCheckpoints
            Write-Host "    [UPD] Paramètres VM (start/stop/checkpoints)" -ForegroundColor Green
            $updated = $true
        }

        if (-not $updated) {
            Write-Host "    [OK] Configuration conforme au CSV." -ForegroundColor DarkGray
        }
        continue
    }

    # Création du dossier
    $vmFolder = "$($main.VMPath)\$vmName"
    if (!(Test-Path $vmFolder)) { New-Item -ItemType Directory -Path $vmFolder | Out-Null }

    # Création de la VM
    New-VM -Name $vmName `
           -MemoryStartupBytes (Convert-MemoryString $main.MemoryStartupBytes) `
           -Generation ([int]$main.VMGeneration) `
           -Path $main.VMPath `
           -NoVHD | Out-Null

    # ── Disques VHD ──────────────────────────────────────────
    foreach ($row in ($rows | Where-Object { $_.VHDPath -ne "" })) {
        $vhdDir = Split-Path $row.VHDPath -Parent
        if (!(Test-Path $vhdDir)) { New-Item -ItemType Directory -Path $vhdDir | Out-Null }
        if (!(Test-Path $row.VHDPath)) {
            New-VHD -Path $row.VHDPath -SizeBytes (Convert-MemoryString $row.VHDSizeBytes) -Dynamic | Out-Null
        }
        Add-VMHardDiskDrive -VMName $vmName -Path $row.VHDPath
        Write-Host "  [OK] Disque : $(Split-Path $row.VHDPath -Leaf)" -ForegroundColor Gray
    }

    # ── Cartes réseau ────────────────────────────────────────
    $defaultNic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    $firstNicName = $main.VMNetworkAdapter
    Rename-VMNetworkAdapter -VMNetworkAdapter $defaultNic -NewName $firstNicName
    Connect-VMNetworkAdapter -VMName $vmName -Name $firstNicName -SwitchName $main.SwitchName
    Write-Host "  [OK] $firstNicName → $($main.SwitchName)" -ForegroundColor Green

    # NICs supplémentaires
    foreach ($row in ($rows | Where-Object { $_.VMNetworkAdapter -notin @("", $firstNicName) -and $_.SwitchName -ne "" })) {
        Add-VMNetworkAdapter -VMName $vmName -Name $row.VMNetworkAdapter -SwitchName $row.SwitchName
        Write-Host "  [OK] $($row.VMNetworkAdapter) → $($row.SwitchName)" -ForegroundColor Green
    }

    # ── Processeurs ──────────────────────────────────────────
    Set-VMProcessor -VMName $vmName -Count ([int]$main.ProcessorCount)

    # ── Mémoire dynamique ────────────────────────────────────
    if ($main.DynamicMemoryEnabled -eq "true") {
        Set-VMMemory -VMName $vmName `
            -DynamicMemoryEnabled $true `
            -MinimumBytes (Convert-MemoryString $main.MemoryMinimumBytes) `
            -MaximumBytes (Convert-MemoryString $main.MemoryMaximumBytes)
    }

    # ── Paramètres VM ────────────────────────────────────────
    Set-VM -Name $vmName `
        -SnapshotFileLocation $main.SnapshotLocation `
        -SmartPagingFilePath  $main.SmartPagingFilePath `
        -AutomaticStartAction $main.AutomaticStartAction `
        -AutomaticStartDelay  ([int]$main.AutomaticStartDelay) `
        -AutomaticStopAction  $main.AutomaticStopAction `
        -AutomaticCheckpointsEnabled ([System.Convert]::ToBoolean($main.AutomaticCheckpointsEnabled))

    # ── Services d'intégration ───────────────────────────────
    if ($main.IntegrationServiceToDisable) {
        Get-VMIntegrationService -VMName $vmName |
            Where-Object { $_.Name -like "*$($main.IntegrationServiceToDisable)*" } |
            ForEach-Object { Disable-VMIntegrationService -VMName $vmName -Name $_.Name }
    }

    if ($main.IntegrationServiceToEnable) {
        Get-VMIntegrationService -VMName $vmName |
            Where-Object { $_.Name -like "*$($main.IntegrationServiceToEnable)*" } |
            ForEach-Object { Enable-VMIntegrationService -VMName $vmName -Name $_.Name }
    }

    # ── ISO + boot ───────────────────────────────────────────
    $isoPath = Get-IsoForVM -OS $main.OS
    if ($isoPath -and (Test-Path $isoPath)) {
        Add-VMDvdDrive -VMName $vmName -Path $isoPath
        Set-VMFirmware -VMName $vmName -FirstBootDevice (Get-VMDvdDrive -VMName $vmName)
        Write-Host "  [OK] ISO monté ($($main.OS)), boot configuré." -ForegroundColor Green
    } elseif ($isoPath) {
        Write-Host "  [WARN] ISO non trouvé : $isoPath" -ForegroundColor Yellow
    }

    # ── Secure Boot pour OPNsense (FreeBSD) ──────────────────
    if ($main.OS -like "OPNsense*") {
        Set-VMFirmware -VMName $vmName -EnableSecureBoot Off
        Write-Host "  [OK] Secure Boot désactivé (OPNsense/FreeBSD)" -ForegroundColor Green
    }

    Write-Host "  >>> $vmName créée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  Reconcile : gestion des VMs absentes du CSV
# ══════════════════════════════════════════════════════════════
if ($Reconcile) {
    Write-Host "`n=== Reconcile — VMs hors CSV ===" -ForegroundColor Magenta

    $existingVMs = Get-VM | Select-Object -ExpandProperty Name
    $orphans = $existingVMs | Where-Object { $_ -notin $vmNames }

    if ($orphans.Count -eq 0) {
        Write-Host "  Aucune VM orpheline détectée." -ForegroundColor Green
    } else {
        Write-Host "  VMs absentes du CSV : $($orphans -join ', ')" -ForegroundColor Yellow

        foreach ($orphan in $orphans) {
            $vm = Get-VM -Name $orphan
            Write-Host "`n  VM : $orphan (État: $($vm.State))" -ForegroundColor White

            $action = Read-Host "    Action ? (s)upprimer / (a)jouter au CSV / (N) ignorer"

            # ── Ajouter au CSV ───────────────────────────────────
            if ($action -in @('a', 'A', 'ajouter')) {
                Write-Host "    Export de '$orphan' vers le CSV..." -ForegroundColor Cyan

                $nics     = Get-VMNetworkAdapter -VMName $orphan
                $vhds     = Get-VMHardDiskDrive -VMName $orphan
                $memory   = Get-VMMemory -VMName $orphan
                $proc     = (Get-VMProcessor -VMName $orphan).Count
                $firmware = Get-VMFirmware -VMName $orphan -ErrorAction SilentlyContinue
                $vmObj    = Get-VM -Name $orphan

                # Déterminer l'OS approximatif (heuristique)
                $guessOS = ""
                if ($firmware -and $firmware.SecureBoot -eq 'Off') { $guessOS = "OPNsense" }

                $dynEnabled = if ($memory.DynamicMemoryEnabled) { "true" } else { "false" }
                $memStart   = "$([math]::Ceiling($memory.Startup / 1GB))GB"
                $memMin     = "$([math]::Ceiling($memory.Minimum / 1GB))GB"
                $memMax     = "$([math]::Ceiling($memory.Maximum / 1GB))GB"

                # Première ligne = VM principale + première NIC + premier VHD
                $firstNic  = $nics | Select-Object -First 1
                $firstVhd  = $vhds | Select-Object -First 1
                $vhdSize   = if ($firstVhd) { "$([math]::Ceiling((Get-VHD $firstVhd.Path).Size / 1GB))GB" } else { "" }

                $baseLine = [ordered]@{
                    VMName                     = $orphan
                    OS                         = $guessOS
                    Hostname                   = $orphan
                    ROLES                      = ""
                    VMPath                     = $vmObj.Path
                    VMNetworkAdapter           = if ($firstNic) { $firstNic.Name } else { "" }
                    SwitchName                 = if ($firstNic) { $firstNic.SwitchName } else { "" }
                    IPAddress                  = ""
                    DynamicMemoryEnabled       = $dynEnabled
                    MemoryStartupBytes         = $memStart
                    MemoryMinimumBytes         = $memMin
                    MemoryMaximumBytes         = $memMax
                    ProcessorCount             = $proc
                    SnapshotLocation           = $vmObj.SnapshotFileLocation
                    SmartPagingFilePath        = $vmObj.SmartPagingFilePath
                    VHDPath                    = if ($firstVhd) { $firstVhd.Path } else { "" }
                    VHDSizeBytes               = $vhdSize
                    VMGeneration               = $vmObj.Generation
                    AutomaticStartAction       = $vmObj.AutomaticStartAction
                    AutomaticStopAction        = $vmObj.AutomaticStopAction
                    AutomaticStartDelay        = $vmObj.AutomaticStartDelay
                    AutomaticCheckpointsEnabled = $vmObj.AutomaticCheckpointsEnabled.ToString().ToLower()
                    IntegrationServiceToDisable = ""
                    IntegrationServiceToEnable  = ""
                }

                # Convertir en ligne CSV et ajouter au fichier
                $csvLines = @()
                $csvLines += ($baseLine.Values -join ",")

                # Lignes supplémentaires pour les NICs/VHDs additionnels
                $extraNics = @($nics | Select-Object -Skip 1)
                $extraVhds = @($vhds | Select-Object -Skip 1)
                $extraCount = [Math]::Max($extraNics.Count, $extraVhds.Count)

                for ($i = 0; $i -lt $extraCount; $i++) {
                    $extraLine = [ordered]@{
                        VMName = $orphan; OS = ""; Hostname = ""; ROLES = ""; VMPath = ""
                        VMNetworkAdapter = ""; SwitchName = ""; IPAddress = ""
                        DynamicMemoryEnabled = ""; MemoryStartupBytes = ""
                        MemoryMinimumBytes = ""; MemoryMaximumBytes = ""
                        ProcessorCount = ""; SnapshotLocation = ""; SmartPagingFilePath = ""
                        VHDPath = ""; VHDSizeBytes = ""; VMGeneration = ""
                        AutomaticStartAction = ""; AutomaticStopAction = ""
                        AutomaticStartDelay = ""; AutomaticCheckpointsEnabled = ""
                        IntegrationServiceToDisable = ""; IntegrationServiceToEnable = ""
                    }

                    if ($i -lt $extraNics.Count) {
                        $extraLine.VMNetworkAdapter = $extraNics[$i].Name
                        $extraLine.SwitchName      = $extraNics[$i].SwitchName
                    }
                    if ($i -lt $extraVhds.Count) {
                        $extraLine.VHDPath     = $extraVhds[$i].Path
                        $extraLine.VHDSizeBytes = "$([math]::Ceiling((Get-VHD $extraVhds[$i].Path).Size / 1GB))GB"
                    }
                    $csvLines += ($extraLine.Values -join ",")
                }

                # Append au CSV
                $utf8BOM = New-Object System.Text.UTF8Encoding $true
                foreach ($line in $csvLines) {
                    [System.IO.File]::AppendAllText($CsvPath, "`r`n$line", $utf8BOM)
                }

                Write-Host "    [OK] '$orphan' ajouté au CSV ($($csvLines.Count) ligne(s))." -ForegroundColor Green
                continue
            }

            # ── Supprimer la VM ──────────────────────────────────
            if ($action -in @('s', 'S', 'supprimer', 'o', 'O', 'oui', 'y', 'Y', 'yes')) {
                # Arrêter la VM si elle tourne
                if ($vm.State -ne 'Off') {
                    Write-Host "    Arrêt de '$orphan'..." -ForegroundColor Gray
                    Stop-VM -Name $orphan -TurnOff -Force
                }

                # Récupérer les chemins des VHDs avant suppression
                $vhds = Get-VMHardDiskDrive -VMName $orphan | Select-Object -ExpandProperty Path

                # Supprimer la VM
                Remove-VM -Name $orphan -Force
                Write-Host "    [OK] VM '$orphan' supprimée." -ForegroundColor Green

                # Supprimer les fichiers VHD
                foreach ($vhd in $vhds) {
                    if (Test-Path $vhd) {
                        Remove-Item -Path $vhd -Force
                        Write-Host "    [OK] Disque supprimé : $(Split-Path $vhd -Leaf)" -ForegroundColor Green
                    }
                }

                # Supprimer le dossier de la VM s'il est vide
                $vmFolder = Split-Path $vhds[0] -Parent -ErrorAction SilentlyContinue
                if ($vmFolder -and (Test-Path $vmFolder)) {
                    $remaining = Get-ChildItem -Path $vmFolder -Recurse -Force
                    if ($remaining.Count -eq 0) {
                        Remove-Item -Path $vmFolder -Force -Recurse
                        Write-Host "    [OK] Dossier supprimé : $vmFolder" -ForegroundColor Green
                    }
                }
                continue
            }

            # ── Ignorer ──────────────────────────────────────────
            Write-Host "    [SKIP] '$orphan' conservée." -ForegroundColor Yellow
        }
    }
}

# ══════════════════════════════════════════════════════════════
Write-Host "`n=== Récapitulatif ===" -ForegroundColor Cyan
Get-VM |
    Select-Object Name, State,
        @{N="RAM";E={"$([math]::Round($_.MemoryStartup/1GB,1))GB"}},
        ProcessorCount,
        @{N="NICs";E={(Get-VMNetworkAdapter -VMName $_.Name | Measure-Object).Count}} |
    Format-Table -AutoSize
