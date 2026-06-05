
```powershell
# ==========================================
# Installation NPS + Enregistrement dans ADDS
# À exécuter en PowerShell "Exécuter en tant qu'administrateur"
# Compte requis : administrateur local + droits d'enregistrement dans AD
# ==========================================

$ErrorActionPreference = "Stop"

Write-Host "=== Vérification des prérequis ===" -ForegroundColor Cyan

# Vérifie si le serveur est joint au domaine
$cs = Get-CimInstance Win32_ComputerSystem
if (-not $cs.PartOfDomain) {
    throw "Ce serveur n'est pas joint à un domaine Active Directory."
}

Write-Host "Serveur joint au domaine : $($cs.Domain)" -ForegroundColor Green

Write-Host "=== Installation du rôle NPS ===" -ForegroundColor Cyan

# Installe Network Policy and Access Services + outils d'administration
$install = Install-WindowsFeature -Name NPAS -IncludeManagementTools

if (-not $install.Success) {
    throw "L'installation du rôle NPAS/NPS a échoué."
}

Write-Host "Rôle NPS installé avec succès." -ForegroundColor Green

# Un redémarrage est requis après l'installation du rôle NPAS
if ($install.RestartNeeded -eq "Yes") {
    Write-Host "REDÉMARRAGE REQUIS. Relancez ce script après le redémarrage du serveur." -ForegroundColor Yellow
    exit 0
}

Write-Host "=== Démarrage et configuration du service NPS ===" -ForegroundColor Cyan

# Le service NPS s'appelle 'IAS' en interne (héritage historique)
$svc = Get-Service -Name IAS -ErrorAction SilentlyContinue
if (-not $svc) {
    throw "Le service NPS (IAS) est introuvable. Vérifiez que le serveur a bien été redémarré après l'installation du rôle."
}

Set-Service -Name IAS -StartupType Automatic
Start-Service -Name IAS

Write-Host "Service NPS démarré et mis en automatique." -ForegroundColor Green

Write-Host "=== Enregistrement du serveur NPS dans Active Directory ===" -ForegroundColor Cyan

# Enregistrement dans le domaine AD du serveur
netsh nps add registeredserver

if ($LASTEXITCODE -ne 0) {
    throw "L'enregistrement du serveur NPS dans Active Directory a échoué."
}

Write-Host "Serveur NPS enregistré dans Active Directory avec succès." -ForegroundColor Green
Write-Host "=== Terminé ===" -ForegroundColor Cyan
```