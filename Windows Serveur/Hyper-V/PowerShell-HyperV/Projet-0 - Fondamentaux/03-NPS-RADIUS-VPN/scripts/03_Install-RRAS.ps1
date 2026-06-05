# ============================================================
# 03_Install-RRAS.ps1
# Installe Remote Access (RRAS) : VPN + Routing + outils.
# S'exécute LOCALEMENT sur le routeur VPN (RTR).
# La configuration "Configure and Enable RRAS" reste à finaliser
# via la console rrasmgmt.msc (assistant VPN/RADIUS).
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Vérification du système ===" -ForegroundColor Cyan
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "  OS : $($os.Caption)" -ForegroundColor Green

# ── Rôles RRAS ────────────────────────────────────────────────
$features = @("RemoteAccess", "DirectAccess-VPN", "Routing", "RSAT-RemoteAccess-PowerShell")

Write-Host "`n=== Installation des rôles RRAS ===" -ForegroundColor Cyan
$missing = $features | Where-Object { -not (Get-WindowsFeature -Name $_).Installed }
if (-not $missing) {
    Write-Host "  [SKIP] Tous les rôles RRAS sont déjà installés." -ForegroundColor Yellow
} else {
    $result = Install-WindowsFeature -Name $missing -IncludeManagementTools
    if (-not $result.Success) { throw "L'installation des rôles RRAS a échoué." }
    Write-Host "  [OK] Rôles installés : $($missing -join ', ')." -ForegroundColor Green
}

# ── Service RemoteAccess ──────────────────────────────────────
Set-Service -Name RemoteAccess -StartupType Automatic
Start-Service -Name RemoteAccess -ErrorAction SilentlyContinue
Write-Host "  [OK] Service RemoteAccess démarré." -ForegroundColor Green

Write-Host "`n=== Interfaces réseau ===" -ForegroundColor Cyan
Get-NetAdapter | Select-Object Name, Status, MacAddress, LinkSpeed | Format-Table -AutoSize

Write-Host "`n=== Étape suivante (console) ===" -ForegroundColor Yellow
Write-Host "  Ouvrir 'rrasmgmt.msc' -> 'Configurer et activer le routage et l'accès distant'" -ForegroundColor Gray
Write-Host "  Choisir 'Accès VPN', interface publique = WAN, et l'authentification RADIUS (NPS)." -ForegroundColor Gray
