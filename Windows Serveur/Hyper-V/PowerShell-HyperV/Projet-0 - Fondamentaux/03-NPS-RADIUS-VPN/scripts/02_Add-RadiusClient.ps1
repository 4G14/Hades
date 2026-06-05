# ============================================================
# 02_Add-RadiusClient.ps1
# Déclare le routeur VPN (RTR) comme client RADIUS sur le NPS.
# S'exécute LOCALEMENT sur le serveur NPS.
# ============================================================

param(
    [string]$ClientName   = "G2-KAHN-RTR",
    [string]$ClientIp     = "10.31.2.254",
    [string]$SharedSecret = 'Pa$$w0rd'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Import-Module NPS -ErrorAction SilentlyContinue

Write-Host "`n=== Client RADIUS '$ClientName' ($ClientIp) ===" -ForegroundColor Cyan

$existing = Get-NpsRadiusClient -Name $ClientName -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "  [SKIP] Client RADIUS '$ClientName' déjà présent." -ForegroundColor Yellow
} else {
    New-NpsRadiusClient -Name $ClientName -Address $ClientIp -SharedSecret $SharedSecret | Out-Null
    Write-Host "  [OK] Client RADIUS '$ClientName' créé." -ForegroundColor Green
}

Write-Host "`n--- Clients RADIUS ---" -ForegroundColor Cyan
Get-NpsRadiusClient | Select-Object Name, Address, Enabled | Format-Table -AutoSize

Write-Host "`n[i] Pensez à créer la stratégie réseau (Network Policy) côté NPS :" -ForegroundColor Cyan
Write-Host "    Condition : Type de port NAS = Virtuel (VPN) ; Permission : Accès accordé." -ForegroundColor Gray
