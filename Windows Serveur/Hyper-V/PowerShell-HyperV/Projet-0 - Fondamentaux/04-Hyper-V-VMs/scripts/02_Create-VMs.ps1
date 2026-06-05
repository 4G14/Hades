# ============================================================
# 02_Create-VMs.ps1
# Crée des VM Gen2 depuis un CSV (RAM dynamique, 2 cartes réseau,
# disque, ISO de boot). Idempotent : ne recrée pas une VM existante.
# S'exécute LOCALEMENT sur l'hôte Hyper-V.
# ============================================================

param(
    [string]$CsvPath  = "$PSScriptRoot\..\data\VMs.csv",
    [string]$IsoPath  = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function ConvertTo-Bytes {
    param([string]$Value)
    if ($Value -match "MB") { return [int64]($Value -replace "MB","") * 1MB }
    if ($Value -match "GB") { return [int64]($Value -replace "GB","") * 1GB }
    return [int64]$Value
}

$rows = Import-Csv -Path $CsvPath
Write-Host "`n=== Création des VM depuis $CsvPath ===" -ForegroundColor Cyan

foreach ($r in $rows) {
    $name = $r.VMName
    if (Get-VM -Name $name -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] VM '$name' existe déjà." -ForegroundColor Yellow
        continue
    }

    $vmFolder = Join-Path $r.VMPath $name
    $vhdPath  = Join-Path $vmFolder "$name.vhdx"
    if (-not (Test-Path $vmFolder)) { New-Item -ItemType Directory -Path $vmFolder | Out-Null }

    Write-Host "`n  Création de '$name'..." -ForegroundColor Cyan
    New-VM -Name $name `
           -Generation ([int]$r.Generation) `
           -MemoryStartupBytes (ConvertTo-Bytes $r.MemoryStartupBytes) `
           -NewVHDPath $vhdPath `
           -NewVHDSizeBytes (ConvertTo-Bytes $r.VHDSizeBytes) `
           -Path $r.VMPath `
           -SwitchName $r.SwitchLAN1 | Out-Null

    # CPU
    Set-VMProcessor -VMName $name -Count ([int]$r.ProcessorCount)

    # Mémoire dynamique
    Set-VMMemory -VMName $name -DynamicMemoryEnabled $true `
                 -MinimumBytes (ConvertTo-Bytes $r.MemoryMinimumBytes) `
                 -StartupBytes (ConvertTo-Bytes $r.MemoryStartupBytes) `
                 -MaximumBytes (ConvertTo-Bytes $r.MemoryMaximumBytes)

    # Renomme la 1re carte en LAN1
    $nic1 = Get-VMNetworkAdapter -VMName $name | Select-Object -First 1
    Rename-VMNetworkAdapter -VMNetworkAdapter $nic1 -NewName "LAN1"

    # Ajoute LAN2 si défini
    if ($r.SwitchLAN2) {
        Add-VMNetworkAdapter -VMName $name -Name "LAN2" -SwitchName $r.SwitchLAN2
        Write-Host "    Carte LAN2 -> $($r.SwitchLAN2)" -ForegroundColor Gray
    }

    # ISO + boot
    if (Test-Path $IsoPath) {
        Add-VMDvdDrive -VMName $name -Path $IsoPath
        Set-VMFirmware -VMName $name -FirstBootDevice (Get-VMDvdDrive -VMName $name)
        Write-Host "    ISO monté, boot DVD configuré." -ForegroundColor Gray
    } else {
        Write-Host "    [!] ISO introuvable : $IsoPath" -ForegroundColor Yellow
    }

    # Démarrage / arrêt automatiques
    Set-VM -Name $name -AutomaticStartAction Nothing -AutomaticStopAction ShutDown `
           -AutomaticCheckpointsEnabled $false

    Write-Host "  [OK] VM '$name' créée." -ForegroundColor Green
}

Write-Host "`n--- Résultat ---" -ForegroundColor Cyan
Get-VM | Select-Object Name, State, ProcessorCount, MemoryStartup | Format-Table -AutoSize
