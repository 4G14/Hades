# ============================================================
# Script 4 — Jonction au domaine G2-KAHN.local
# À exécuter localement sur chaque VM (KAHN-G2-SRV1, KAHN-G2-RTR)
# Groupe 2 — TP Evaluation AYNE
# ============================================================

param(
    [string]$DomainName   = "G2-KAHN.local",
    [string]$DnsServer    = "10.31.2.11",
    [string]$AdminUser    = "G2-KAHN\Administrateur",
    [string]$AdminPass    = ""           # Fourni par Ansible via vault
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Préparation jonction domaine $DomainName ===" -ForegroundColor Cyan

# --- 1. Vérification : déjà dans le domaine ? ---
$currentDomain = (Get-WmiObject Win32_ComputerSystem).Domain
if ($currentDomain -eq $DomainName) {
    Write-Host "  [SKIP] Machine déjà membre de $DomainName." -ForegroundColor Yellow
    exit 0
}

Write-Host "  Domaine actuel : $currentDomain" -ForegroundColor Gray

# --- 2. Configurer le DNS vers le DC ---
Write-Host "`n  Configuration DNS → $DnsServer..." -ForegroundColor White
$adapter = Get-NetAdapter | Where-Object { $_.Status -eq "Up" } | Select-Object -First 1
if ($adapter) {
    Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $DnsServer
    Write-Host "  [OK] DNS configuré sur $($adapter.Name)" -ForegroundColor Green
}

# --- 3. Tester la résolution DNS du domaine ---
Write-Host "`n  Test résolution DNS du domaine..." -ForegroundColor White
try {
    $resolve = Resolve-DnsName -Name $DomainName -ErrorAction Stop
    Write-Host "  [OK] Domaine résolu : $($resolve[0].IPAddress)" -ForegroundColor Green
} catch {
    Write-Warning "  [WARN] Impossible de résoudre $DomainName. Vérifier le DC et le DNS."
}

# --- 4. Jonction au domaine ---
Write-Host "`n  Jonction au domaine $DomainName..." -ForegroundColor White

$securePass = ConvertTo-SecureString $AdminPass -AsPlainText -Force
$credential  = New-Object System.Management.Automation.PSCredential($AdminUser, $securePass)

Add-Computer -DomainName $DomainName `
             -Credential  $credential `
             -Restart      `
             -Force

Write-Host "  [OK] Jonction initiée — redémarrage en cours..." -ForegroundColor Green
