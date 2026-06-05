# ============================================================
# 02_Create-VMs.ps1
# S'exécute LOCALEMENT sur HYPERV1 (via Invoke-Command)
# ============================================================

param(
    [string]$CsvPath = "C:\HYPER-V\VMs_G2.csv",
    [string]$IsoPath = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Convert-MemoryString ([string]$Value) {
    if ($Value -match "^(\d+)GB$") { return [int64]$Matches[1] * 1GB }
    if ($Value -match "^(\d+)MB$") { return [int64]$Matches[1] * 1MB }
    throw "Format mémoire inconnu : '$Value'"
}

$data    = Import-Csv -Path $CsvPath
$vmNames = $data | Where-Object { $_.VMName -ne "" -and $_.VMPath -ne "" } |
           Select-Object -ExpandProperty VMName -Unique

Write-Host "`n=== Création des VM depuis $CsvPath ===" -ForegroundColor Cyan

foreach ($vmName in $vmNames) {

    $rows = $data | Where-Object { $_.VMName -eq $vmName }
    $main = $rows | Where-Object { $_.VMPath -ne "" -and $_.VMGeneration -ne "" } | Select-Object -First 1

    Write-Host "`n--- $vmName ---" -ForegroundColor Cyan

    # Idempotence : skip si la VM existe déjà
    if (Get-VM -Name $vmName -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] VM déjà présente." -ForegroundColor Yellow
        continue
    }

    # Création
    $vmFolder = "$($main.VMPath)\$vmName"
    if (!(Test-Path $vmFolder)) { New-Item -ItemType Directory -Path $vmFolder | Out-Null }

    New-VM -Name $vmName `
           -MemoryStartupBytes (Convert-MemoryString $main.MemoryStartupBytes) `
           -Generation ([int]$main.VMGeneration) `
           -Path $main.VMPath `
           -NoVHD | Out-Null

    # Disques VHD
    foreach ($row in ($rows | Where-Object { $_.VHDPath -ne "" })) {
        $vhdDir = Split-Path $row.VHDPath -Parent
        if (!(Test-Path $vhdDir)) { New-Item -ItemType Directory -Path $vhdDir | Out-Null }
        if (!(Test-Path $row.VHDPath)) {
            New-VHD -Path $row.VHDPath -SizeBytes (Convert-MemoryString $row.VHDSizeBytes) -Dynamic | Out-Null
        }
        Add-VMHardDiskDrive -VMName $vmName -Path $row.VHDPath
        Write-Host "  [OK] Disque : $(Split-Path $row.VHDPath -Leaf)" -ForegroundColor Gray
    }

    # Cartes réseau
    $defaultNic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    Rename-VMNetworkAdapter -VMNetworkAdapter $defaultNic -NewName "LAN1"
    Connect-VMNetworkAdapter -VMName $vmName -Name "LAN1" -SwitchName $main.SwitchName
    Write-Host "  [OK] LAN1 → $($main.SwitchName)" -ForegroundColor Green

    foreach ($row in ($rows | Where-Object { $_.VMNetworkAdapter -notin @("","LAN1") -and $_.SwitchName -ne "" })) {
        Add-VMNetworkAdapter -VMName $vmName -Name $row.VMNetworkAdapter -SwitchName $row.SwitchName
        Write-Host "  [OK] $($row.VMNetworkAdapter) → $($row.SwitchName)" -ForegroundColor Green
    }

    # Processeurs
    Set-VMProcessor -VMName $vmName -Count ([int]$main.ProcessorCount)

    # Mémoire dynamique
    if ($main.DynamicMemoryEnabled -eq "true") {
        Set-VMMemory -VMName $vmName `
            -DynamicMemoryEnabled $true `
            -MinimumBytes (Convert-MemoryString $main.MemoryMinimumBytes) `
            -MaximumBytes (Convert-MemoryString $main.MemoryMaximumBytes)
    }

    # Paramètres VM
    Set-VM -Name $vmName `
        -SnapshotFileLocation $main.SnapshotLocation `
        -SmartPagingFilePath  $main.SmartPagingFilePath `
        -AutomaticStartAction $main.AutomaticStartAction `
        -AutomaticStartDelay  ([int]$main.AutomaticStartDelay) `
        -AutomaticStopAction  $main.AutomaticStopAction `
        -AutomaticCheckpointsEnabled ([System.Convert]::ToBoolean($main.AutomaticCheckpointsEnabled))

    # Services d'intégration
    Get-VMIntegrationService -VMName $vmName |
        Where-Object { $_.Name -like "*$($main.IntegrationServiceToDisable)*" } |
        ForEach-Object { Disable-VMIntegrationService -VMName $vmName -Name $_.Name }

    Get-VMIntegrationService -VMName $vmName |
        Where-Object { $_.Name -like "*$($main.IntegrationServiceToEnable)*" } |
        ForEach-Object { Enable-VMIntegrationService -VMName $vmName -Name $_.Name }

    # ISO + boot
    if (Test-Path $IsoPath) {
        Add-VMDvdDrive -VMName $vmName -Path $IsoPath
        Set-VMFirmware -VMName $vmName -FirstBootDevice (Get-VMDvdDrive -VMName $vmName)
        Write-Host "  [OK] ISO monté, boot configuré." -ForegroundColor Green
    }

    Write-Host "  >>> $vmName créée." -ForegroundColor Green
}

Write-Host "`n=== Récapitulatif ===" -ForegroundColor Cyan
Get-VM | Select-Object Name, State, @{N="RAM";E={"$([math]::Round($_.MemoryStartup/1GB,1))GB"}}, ProcessorCount | Format-Table -AutoSize
