# ============================================================
# 02b_Clone-VM.ps1
# Clone une VM existante (copie du VHD + reprise des paramètres).
# Utile pour créer rapidement un second DC à partir du premier.
# S'exécute LOCALEMENT sur l'hôte Hyper-V.
# ============================================================

param(
    [Parameter(Mandatory)] [string]$SourceVM,
    [Parameter(Mandatory)] [string]$NewVM,
    [string]$HyperVRoot = "C:\HYPERV"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (Get-VM -Name $NewVM -ErrorAction SilentlyContinue) {
    Write-Host "  [SKIP] La VM '$NewVM' existe déjà." -ForegroundColor Yellow
    return
}

$source = Get-VM -Name $SourceVM
$destinationPath = Join-Path $HyperVRoot $NewVM
$sourceVHDPath   = (Get-VMHardDiskDrive -VMName $SourceVM | Select-Object -First 1).Path
$newVHDPath      = Join-Path $destinationPath "$NewVM.vhdx"

if (-not (Test-Path $destinationPath)) { New-Item -ItemType Directory -Path $destinationPath | Out-Null }

Write-Host "`n=== Clonage de '$SourceVM' -> '$NewVM' ===" -ForegroundColor Cyan
Write-Host "  Copie du disque (peut être long)..." -ForegroundColor Gray
Copy-Item -Path $sourceVHDPath -Destination $newVHDPath

$switch = (Get-VMNetworkAdapter -VMName $SourceVM | Select-Object -First 1).SwitchName

New-VM -Name $NewVM `
       -MemoryStartupBytes $source.MemoryStartup `
       -Generation $source.Generation `
       -VHDPath $newVHDPath `
       -SwitchName $switch `
       -Path $HyperVRoot | Out-Null

# Lecteur DVD (reprend l'ISO source si présent)
$sourceISO = (Get-VMDvdDrive -VMName $SourceVM | Select-Object -First 1).Path
if ($sourceISO) { Add-VMDvdDrive -VMName $NewVM -Path $sourceISO }

# Paramètres
Set-VMProcessor -VMName $NewVM -Count $source.ProcessorCount
Set-VMMemory -VMName $NewVM -DynamicMemoryEnabled $true
Set-VM -Name $NewVM -AutomaticCheckpointsEnabled $true `
       -AutomaticStopAction ShutDown -AutomaticStartAction Nothing

Write-Host "  [OK] VM '$NewVM' clonée depuis '$SourceVM'." -ForegroundColor Green
