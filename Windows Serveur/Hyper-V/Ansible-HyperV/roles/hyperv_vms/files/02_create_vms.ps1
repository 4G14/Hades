# ============================================================
# Script 2 — Création des VM Hyper-V depuis un fichier CSV
# Groupe 2 — TP Evaluation AYNE
# ============================================================

param(
    [string]$CsvPath  = "C:\HYPER-V\VMs_G2.csv",
    [string]$IsoPath  = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ----------------------------------------------------------
# Fonctions utilitaires
# ----------------------------------------------------------

function Convert-MemoryString {
    param([string]$Value)
    if ($Value -match "^(\d+(?:\.\d+)?)GB$") { return [int64]($Matches[1]) * 1GB }
    if ($Value -match "^(\d+(?:\.\d+)?)MB$") { return [int64]($Matches[1]) * 1MB }
    throw "Format mémoire non reconnu : '$Value'"
}

function Get-OrCreateDir {
    param([string]$Path)
    if (!(Test-Path $Path)) {
        New-Item -ItemType Directory -Path $Path | Out-Null
        Write-Host "    Dossier créé : $Path" -ForegroundColor Gray
    }
}

# ----------------------------------------------------------
# Lecture du CSV
# ----------------------------------------------------------

if (!(Test-Path $CsvPath)) { throw "CSV introuvable : $CsvPath" }
$data = Import-Csv -Path $CsvPath

$vmNames = $data |
    Where-Object { $_.VMName -ne "" -and $_.VMPath -ne "" } |
    Select-Object -ExpandProperty VMName -Unique

Write-Host "`n=== Création des VM depuis $CsvPath ===" -ForegroundColor Cyan
Write-Host "VM à traiter : $($vmNames -join ', ')" -ForegroundColor White

foreach ($vmName in $vmNames) {

    $rows = $data | Where-Object { $_.VMName -eq $vmName }
    $main = $rows | Where-Object { $_.VMPath -ne "" -and $_.VMGeneration -ne "" } |
            Select-Object -First 1

    Write-Host "`n--- VM : $vmName ---" -ForegroundColor Cyan

    # Vérification si la VM existe déjà
    if (Get-VM -Name $vmName -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] VM '$vmName' existe déjà." -ForegroundColor Yellow
        continue
    }

    $VMPath = $main.VMPath
    Get-OrCreateDir -Path "$VMPath\$vmName"

    # --- Création de la VM (sans VHD) ---
    $memStart = Convert-MemoryString -Value $main.MemoryStartupBytes

    New-VM -Name $vmName `
           -MemoryStartupBytes $memStart `
           -Generation ([int]$main.VMGeneration) `
           -Path $VMPath `
           -NoVHD | Out-Null

    Write-Host "  [OK] VM créée (génération $($main.VMGeneration), RAM start $($main.MemoryStartupBytes))" -ForegroundColor Green

    # --- Disques VHD ---
    foreach ($row in $rows) {
        if ($row.VHDPath -eq "") { continue }

        $vhdPath = $row.VHDPath
        $vhdSize = Convert-MemoryString -Value $row.VHDSizeBytes

        Get-OrCreateDir -Path (Split-Path $vhdPath -Parent)

        if (!(Test-Path $vhdPath)) {
            New-VHD -Path $vhdPath -SizeBytes $vhdSize -Dynamic | Out-Null
            Write-Host "  [OK] VHD créé : $(Split-Path $vhdPath -Leaf) ($($row.VHDSizeBytes))" -ForegroundColor Green
        } else {
            Write-Host "  [SKIP] VHD existe déjà : $vhdPath" -ForegroundColor Yellow
        }

        Add-VMHardDiskDrive -VMName $vmName -Path $vhdPath
    }

    # --- Cartes réseau ---
    # Renommer la carte par défaut en LAN1
    $defaultNic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    if ($defaultNic) {
        Rename-VMNetworkAdapter -VMNetworkAdapter $defaultNic -NewName "LAN1"
    }
    Connect-VMNetworkAdapter -VMName $vmName -Name "LAN1" -SwitchName $main.SwitchName
    Write-Host "  [OK] LAN1 connectée à $($main.SwitchName)" -ForegroundColor Green

    # Cartes supplémentaires (ex : LAN2 sur KAHN-G2-RTR)
    $extraNics = $rows | Where-Object { $_.VMNetworkAdapter -ne "" -and $_.VMNetworkAdapter -ne "LAN1" -and $_.SwitchName -ne "" }
    foreach ($nicRow in $extraNics) {
        Add-VMNetworkAdapter -VMName $vmName -Name $nicRow.VMNetworkAdapter -SwitchName $nicRow.SwitchName
        Write-Host "  [OK] $($nicRow.VMNetworkAdapter) ajoutée sur $($nicRow.SwitchName)" -ForegroundColor Green
    }

    # --- Processeurs ---
    Set-VMProcessor -VMName $vmName -Count ([int]$main.ProcessorCount)
    Write-Host "  [OK] Processeurs : $($main.ProcessorCount)" -ForegroundColor Green

    # --- Mémoire dynamique ---
    if ($main.DynamicMemoryEnabled -eq "true") {
        $memMin = Convert-MemoryString -Value $main.MemoryMinimumBytes
        $memMax = Convert-MemoryString -Value $main.MemoryMaximumBytes
        Set-VMMemory -VMName $vmName `
                     -DynamicMemoryEnabled $true `
                     -MinimumBytes $memMin `
                     -MaximumBytes $memMax
        Write-Host "  [OK] Mémoire dynamique : min=$($main.MemoryMinimumBytes) max=$($main.MemoryMaximumBytes)" -ForegroundColor Green
    }

    # --- Emplacements ---
    Set-VM -Name $vmName `
           -SnapshotFileLocation $main.SnapshotLocation `
           -SmartPagingFilePath  $main.SmartPagingFilePath `
           -AutomaticStartAction $main.AutomaticStartAction `
           -AutomaticStartDelay  ([int]$main.AutomaticStartDelay) `
           -AutomaticStopAction  $main.AutomaticStopAction `
           -AutomaticCheckpointsEnabled ([System.Convert]::ToBoolean($main.AutomaticCheckpointsEnabled))

    # --- Services d'intégration ---
    $svcDis = Get-VMIntegrationService -VMName $vmName |
              Where-Object { $_.Name -like "*$($main.IntegrationServiceToDisable)*" }
    if ($svcDis) {
        Disable-VMIntegrationService -VMName $vmName -Name $svcDis.Name
        Write-Host "  [OK] Service désactivé : $($svcDis.Name)" -ForegroundColor Yellow
    }

    $svcEna = Get-VMIntegrationService -VMName $vmName |
              Where-Object { $_.Name -like "*$($main.IntegrationServiceToEnable)*" }
    if ($svcEna) {
        Enable-VMIntegrationService -VMName $vmName -Name $svcEna.Name
        Write-Host "  [OK] Service activé : $($svcEna.Name)" -ForegroundColor Yellow
    }

    # --- Lecteur DVD + boot ISO ---
    if (Test-Path $IsoPath) {
        Add-VMDvdDrive -VMName $vmName -Path $IsoPath
        Set-VMFirmware -VMName $vmName -FirstBootDevice (Get-VMDvdDrive -VMName $vmName)
        Write-Host "  [OK] ISO monté et boot configuré." -ForegroundColor Green
    } else {
        Write-Host "  [WARN] ISO introuvable : $IsoPath" -ForegroundColor DarkYellow
    }

    Write-Host "  >>> VM $vmName configurée avec succès." -ForegroundColor Green
}

Write-Host "`n=== Récapitulatif des VM ===" -ForegroundColor Cyan
Get-VM | Select-Object Name, State, Generation,
    @{N="RAM(GB)";E={[math]::Round($_.MemoryStartup/1GB,1)}},
    ProcessorCount |
    Format-Table -AutoSize
