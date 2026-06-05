# ============================================================
#  00_Prepare-HyperVHost.ps1
#  Prépare l'hôte Hyper-V : rôle, arborescence, prérequis.
#  À exécuter UNE SEULE FOIS après l'installation de l'OS.
#  Nécessite un redémarrage si le rôle Hyper-V est installé.
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Préparation de l'hôte Hyper-V                    ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan

$needsReboot = $false

# ══════════════════════════════════════════════════════════════
#  1. Vérification des droits administrateur
# ══════════════════════════════════════════════════════════════
Write-Host "`n[1/6] Vérification des privilèges..." -ForegroundColor Yellow

$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)
if (-not $isAdmin) {
    Write-Host "  ERREUR : Ce script doit être exécuté en tant qu'Administrateur." -ForegroundColor Red
    exit 1
}
Write-Host "  [OK] Exécution en tant qu'Administrateur." -ForegroundColor Green

# ══════════════════════════════════════════════════════════════
#  2. Installation du rôle Hyper-V
# ══════════════════════════════════════════════════════════════
Write-Host "`n[2/6] Rôle Hyper-V..." -ForegroundColor Yellow

$hvFeature = Get-WindowsFeature -Name Hyper-V -ErrorAction SilentlyContinue
if ($hvFeature) {
    # Windows Server
    if ($hvFeature.Installed) {
        Write-Host "  [SKIP] Hyper-V déjà installé." -ForegroundColor Green
    } else {
        Install-WindowsFeature -Name Hyper-V -IncludeManagementTools -Restart:$false
        Write-Host "  [OK] Hyper-V installé. Redémarrage nécessaire." -ForegroundColor Green
        $needsReboot = $true
    }
} else {
    # Windows 10/11 (via DISM)
    $hvOptional = Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -ErrorAction SilentlyContinue
    if ($hvOptional.State -eq "Enabled") {
        Write-Host "  [SKIP] Hyper-V déjà activé." -ForegroundColor Green
    } else {
        Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -NoRestart
        Write-Host "  [OK] Hyper-V activé. Redémarrage nécessaire." -ForegroundColor Green
        $needsReboot = $true
    }
}

# ══════════════════════════════════════════════════════════════
#  3. Execution Policy
# ══════════════════════════════════════════════════════════════
Write-Host "`n[3/6] Execution Policy..." -ForegroundColor Yellow

$currentPolicy = Get-ExecutionPolicy -Scope LocalMachine
if ($currentPolicy -in @("RemoteSigned", "Unrestricted", "Bypass")) {
    Write-Host "  [SKIP] Policy déjà à '$currentPolicy'." -ForegroundColor Green
} else {
    Set-ExecutionPolicy -Scope LocalMachine -ExecutionPolicy RemoteSigned -Force
    Write-Host "  [OK] Policy → RemoteSigned." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  4. Création de l'arborescence
# ══════════════════════════════════════════════════════════════
Write-Host "`n[4/6] Arborescence de travail..." -ForegroundColor Yellow

$directories = @(
    "C:\HYPER-V"
    "C:\HYPER-V\scripts"
    "C:\Binaires\ISO"
    "C:\Deploy-AD"
    "C:\Deploy-AD\data"
)

foreach ($dir in $directories) {
    if (Test-Path $dir) {
        Write-Host "  [SKIP] $dir" -ForegroundColor Green
    } else {
        New-Item -Path $dir -ItemType Directory -Force | Out-Null
        Write-Host "  [OK]   $dir créé." -ForegroundColor Green
    }
}

# ══════════════════════════════════════════════════════════════
#  5. Vérification des ressources
# ══════════════════════════════════════════════════════════════
Write-Host "`n[5/6] Ressources système..." -ForegroundColor Yellow

# RAM
$ramGB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 1)
$ramOK = $ramGB -ge 8
$ramColor = if ($ramOK) { "Green" } else { "Red" }
Write-Host "  RAM     : ${ramGB} GB $(if ($ramOK) {'— OK'} else {'— INSUFFISANT (min 8 GB)'})" -ForegroundColor $ramColor

# Espace disque C:
$diskC = Get-PSDrive -Name C
$freeGB = [math]::Round($diskC.Free / 1GB, 1)
$diskOK = $freeGB -ge 50
$diskColor = if ($diskOK) { "Green" } else { "Red" }
Write-Host "  Disque C: ${freeGB} GB libres $(if ($diskOK) {'— OK'} else {'— INSUFFISANT (min 50 GB)'})" -ForegroundColor $diskColor

# CPU virtualisation
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$cores = $cpu.NumberOfLogicalProcessors
Write-Host "  CPU     : $($cpu.Name) — $cores vCPU" -ForegroundColor Green

# ══════════════════════════════════════════════════════════════
#  6. Vérification des ISOs
# ══════════════════════════════════════════════════════════════
Write-Host "`n[6/6] Fichiers ISO..." -ForegroundColor Yellow

$isos = @(
    @{ Name = "Windows Server 2019"; Path = "C:\Binaires\ISO\Windows_Server_2019.iso" }
    @{ Name = "OPNsense";            Path = "C:\Binaires\ISO\OPNsense.iso" }
)

foreach ($iso in $isos) {
    if (Test-Path $iso.Path) {
        $size = [math]::Round((Get-Item $iso.Path).Length / 1GB, 2)
        Write-Host "  [OK]   $($iso.Name) — ${size} GB" -ForegroundColor Green
    } else {
        Write-Host "  [MANQ] $($iso.Name) — $($iso.Path)" -ForegroundColor Yellow
        Write-Host "         Placez l'ISO à cet emplacement avant d'exécuter 00b_Create-VMs.ps1" -ForegroundColor Gray
    }
}

# ══════════════════════════════════════════════════════════════
#  Résumé
# ══════════════════════════════════════════════════════════════
Write-Host "`n╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Préparation terminée                             ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan

if ($needsReboot) {
    Write-Host "`n  ⚠ REDÉMARRAGE NÉCESSAIRE pour activer Hyper-V." -ForegroundColor Red
    Write-Host "  Après le reboot, exécutez :" -ForegroundColor Yellow
    Write-Host "    .\Push-ToLab.ps1" -ForegroundColor White
    Write-Host "    cd C:\HYPER-V\scripts" -ForegroundColor White
    Write-Host "    .\00a_Create-Switches.ps1 -CsvPath C:\HYPER-V\Switches.csv" -ForegroundColor White
} else {
    Write-Host "`n  Prochaine étape :" -ForegroundColor Yellow
    Write-Host "    .\Push-ToLab.ps1" -ForegroundColor White
    Write-Host "    cd C:\HYPER-V\scripts" -ForegroundColor White
    Write-Host "    .\00a_Create-Switches.ps1 -CsvPath C:\HYPER-V\Switches.csv" -ForegroundColor White
    Write-Host "    .\00b_Create-VMs.ps1 -CsvPath C:\HYPER-V\VMs.csv" -ForegroundColor White
}
Write-Host ""
