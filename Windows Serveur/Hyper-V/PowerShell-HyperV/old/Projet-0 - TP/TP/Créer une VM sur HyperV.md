Crée une VM

```powershell
# =========================
# Configuration
# =========================
$VMName      = "G2-RTR1"
$VMPath      = "C:\HYPERV\$VMName"
$VHDPath     = "$VMPath\$VMName.vhdx"
$ISOPath     = "C:\Binaires\ISO\windows.iso"

$SwitchWAN   = "SWITCH-VM-WAN"
$SwitchLAN   = "SWITCH-VM-LAN"

$Generation  = 2
$StartupRAM  = 2GB
$VHDSize     = 127GB
$CPUCount    = 2

# Démarrage / arrêt automatiques
$AutoStartDelay = 30
$AutoStopAction = "ShutDown"   # ShutDown / Save / TurnOff

# =========================
# Vérifications
# =========================
if (Get-VM -Name $VMName -ErrorAction SilentlyContinue) {
    Write-Host "La VM '$VMName' existe déjà." -ForegroundColor Yellow
    exit
}

if (-not (Get-VMSwitch -Name $SwitchWAN -ErrorAction SilentlyContinue)) {
    Write-Host "Le switch '$SwitchWAN' est introuvable." -ForegroundColor Red
    exit
}

if (-not (Get-VMSwitch -Name $SwitchLAN -ErrorAction SilentlyContinue)) {
    Write-Host "Le switch '$SwitchLAN' est introuvable." -ForegroundColor Red
    exit
}

if (-not (Test-Path $VMPath)) {
    New-Item -Path $VMPath -ItemType Directory | Out-Null
}

# =========================
# Création de la VM
# =========================
New-VM `
    -Name $VMName `
    -Generation $Generation `
    -MemoryStartupBytes $StartupRAM `
    -NewVHDPath $VHDPath `
    -NewVHDSizeBytes $VHDSize `
    -Path $VMPath `
    -SwitchName $SwitchWAN

# CPU
Set-VMProcessor -VMName $VMName -Count $CPUCount

# Mémoire dynamique
Set-VMMemory `
    -VMName $VMName `
    -DynamicMemoryEnabled $true `
    -MinimumBytes 2GB `
    -StartupBytes $StartupRAM `
    -MaximumBytes 8GB

# =========================
# Deuxième carte réseau
# =========================
Add-VMNetworkAdapter `
    -VMName $VMName `
    -Name "LAN" `
    -SwitchName $SwitchLAN

# Renomme la première carte réseau en WAN
Rename-VMNetworkAdapter `
    -VMName $VMName `
    -Name "Network Adapter" `
    -NewName "WAN"

# =========================
# Services d'intégration
# =========================
Enable-VMIntegrationService -VMName $VMName -Name "Operating System Shutdown"
Enable-VMIntegrationService -VMName $VMName -Name "Time Synchronization"
Enable-VMIntegrationService -VMName $VMName -Name "Heartbeat"
Enable-VMIntegrationService -VMName $VMName -Name "Key-Value Pair Exchange"
Enable-VMIntegrationService -VMName $VMName -Name "VSS"

# =========================
# Démarrage / arrêt automatiques
# =========================
Set-VM `
    -Name $VMName `
    -AutomaticStartAction StartIfRunning `
    -AutomaticStartDelay $AutoStartDelay `
    -AutomaticStopAction $AutoStopAction

# =========================
# ISO
# =========================
if ($ISOPath -and (Test-Path $ISOPath)) {
    Add-VMDvdDrive -VMName $VMName -Path $ISOPath
    Set-VMFirmware -VMName $VMName -FirstBootDevice (Get-VMDvdDrive -VMName $VMName)
}

# =========================
# Démarrage
# =========================
Start-VM -Name $VMName

Write-Host "La VM '$VMName' a été créée avec 2 cartes réseau : WAN et LAN." -ForegroundColor Green
Write-Host "Services d'intégration activés + démarrage/arrêt automatiques configurés." -ForegroundColor Green
```