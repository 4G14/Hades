# ============================================================
# 03_Add-DC2.ps1
# Joint G2-DC2 au domaine puis le promeut comme DC supplémentaire.
# S'exécute LOCALEMENT sur G2-DC2 (compte administrateur local).
# Prérequis : G2-DC1 démarré, DNS de DC2 pointant vers DC1.
# ============================================================

param(
    [string]$DomainName    = "g2-kahn.local",
    [string]$PrimaryDcIp   = "10.31.2.11",
    [string]$InterfaceAlias = "Ethernet",
    [string]$DatabasePath  = "C:\Windows\NTDS",
    [string]$LogPath       = "C:\Windows\NTDS",
    [string]$SysvolPath    = "C:\Windows\SYSVOL"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Étape 1 — DNS vers DC1 ────────────────────────────────────
Write-Host "`n=== DNS de DC2 -> $PrimaryDcIp ===" -ForegroundColor Cyan
Set-DnsClientServerAddress -InterfaceAlias $InterfaceAlias -ServerAddresses $PrimaryDcIp
Write-Host "  [OK] DNS pointé sur G2-DC1." -ForegroundColor Green

# ── Étape 2 — Rôle AD DS ──────────────────────────────────────
Write-Host "`n=== Installation du rôle AD-Domain-Services ===" -ForegroundColor Cyan
if ((Get-WindowsFeature -Name AD-Domain-Services).Installed) {
    Write-Host "  [SKIP] Rôle AD DS déjà installé." -ForegroundColor Yellow
} else {
    Install-WindowsFeature AD-Domain-Services -IncludeManagementTools | Out-Null
    Write-Host "  [OK] Rôle AD DS installé." -ForegroundColor Green
}

# ── Étape 3 — Promotion DC supplémentaire ─────────────────────
$alreadyDC = $false
try {
    Import-Module ActiveDirectory -ErrorAction Stop
    if (Get-ADDomainController -Identity $env:COMPUTERNAME -ErrorAction Stop) { $alreadyDC = $true }
} catch { $alreadyDC = $false }

if ($alreadyDC) {
    Write-Host "  [SKIP] '$env:COMPUTERNAME' est déjà contrôleur de domaine." -ForegroundColor Yellow
    return
}

Write-Host "`n=== Promotion de $env:COMPUTERNAME comme DC supplémentaire ===" -ForegroundColor Cyan
$domainCred = Get-Credential -Message "Compte Admin du domaine $DomainName" -UserName "$DomainName\Administrateur"
$dsrm       = Read-Host "Mot de passe DSRM" -AsSecureString

Import-Module ADDSDeployment

Install-ADDSDomainController `
    -DomainName  $DomainName `
    -Credential  $domainCred `
    -SafeModeAdministratorPassword $dsrm `
    -InstallDns:$true `
    -DatabasePath $DatabasePath `
    -LogPath      $LogPath `
    -SysvolPath   $SysvolPath `
    -NoRebootOnCompletion:$false `
    -Force:$true

Write-Host "  [OK] Promotion lancée — le serveur va redémarrer." -ForegroundColor Green
