# ============================================================
# 04_Join-Domain.ps1
# S'exécute LOCALEMENT sur chaque VM cible (via Invoke-Command)
# ============================================================

param(
    [string]$DomainName  = "G2-KAHN.local",
    [string]$DnsServer   = "10.31.2.11",
    [string]$AdminUser   = "G2-KAHN\Administrateur",
    [string]$AdminPass   = ""   # Transmis de façon sécurisée par Deploy-All.ps1
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Jonction au domaine '$DomainName' ===" -ForegroundColor Cyan

# Idempotence : déjà membre ?
$cs = Get-WmiObject Win32_ComputerSystem
if ($cs.Domain -eq $DomainName) {
    Write-Host "  [SKIP] Déjà membre de '$DomainName'." -ForegroundColor Yellow
    exit 0
}
Write-Host "  Domaine actuel : $($cs.Domain)" -ForegroundColor Gray

# Configurer le DNS
$adapter = Get-NetAdapter | Where-Object { $_.Status -eq "Up" } | Select-Object -First 1
Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $DnsServer
Write-Host "  [OK] DNS → $DnsServer sur '$($adapter.Name)'" -ForegroundColor Green

# Tester la résolution DNS
try {
    $resolve = Resolve-DnsName -Name $DomainName -ErrorAction Stop
    Write-Host "  [OK] Domaine résolu : $($resolve[0].IPAddress)" -ForegroundColor Green
} catch {
    Write-Warning "  Impossible de résoudre '$DomainName'. Vérifier le DC."
}

# Jonction
$secPass    = ConvertTo-SecureString $AdminPass -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential($AdminUser, $secPass)

Add-Computer -DomainName $DomainName -Credential $credential -Restart -Force
Write-Host "  [OK] Jonction initiée — redémarrage en cours..." -ForegroundColor Green
