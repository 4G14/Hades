# ============================================================
# 01_Install-NPS.ps1
# Installe le rôle NPS (NPAS), démarre le service et enregistre
# le serveur dans Active Directory.
# S'exécute LOCALEMENT sur le serveur NPS (joint au domaine).
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Vérification des prérequis ===" -ForegroundColor Cyan
$cs = Get-CimInstance Win32_ComputerSystem
if (-not $cs.PartOfDomain) {
    throw "Ce serveur n'est pas joint à un domaine Active Directory."
}
Write-Host "  [OK] Serveur joint au domaine : $($cs.Domain)" -ForegroundColor Green

# ── Rôle NPAS ─────────────────────────────────────────────────
Write-Host "`n=== Installation du rôle NPS (NPAS) ===" -ForegroundColor Cyan
if ((Get-WindowsFeature -Name NPAS).Installed) {
    Write-Host "  [SKIP] Rôle NPAS déjà installé." -ForegroundColor Yellow
} else {
    $install = Install-WindowsFeature -Name NPAS -IncludeManagementTools
    if (-not $install.Success) { throw "L'installation du rôle NPAS/NPS a échoué." }
    Write-Host "  [OK] Rôle NPS installé." -ForegroundColor Green
    if ($install.RestartNeeded -eq "Yes") {
        Write-Host "  [!] REDÉMARRAGE REQUIS — relancez ce script après reboot." -ForegroundColor Yellow
        return
    }
}

# ── Service IAS (= NPS en interne) ────────────────────────────
Write-Host "`n=== Démarrage du service NPS ===" -ForegroundColor Cyan
$svc = Get-Service -Name IAS -ErrorAction SilentlyContinue
if (-not $svc) {
    throw "Service NPS (IAS) introuvable — redémarrez après l'installation du rôle."
}
Set-Service -Name IAS -StartupType Automatic
Start-Service -Name IAS
Write-Host "  [OK] Service NPS démarré (automatique)." -ForegroundColor Green

# ── Enregistrement AD ─────────────────────────────────────────
Write-Host "`n=== Enregistrement NPS dans Active Directory ===" -ForegroundColor Cyan
netsh nps add registeredserver
if ($LASTEXITCODE -ne 0) {
    throw "L'enregistrement du serveur NPS dans Active Directory a échoué."
}
Write-Host "  [OK] Serveur NPS enregistré dans AD." -ForegroundColor Green
