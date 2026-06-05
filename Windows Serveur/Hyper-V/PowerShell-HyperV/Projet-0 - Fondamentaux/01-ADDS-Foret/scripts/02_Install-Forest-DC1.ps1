# ============================================================
# 02_Install-Forest-DC1.ps1
# Installe AD DS sur G2-DC1, crée la forêt et promeut le 1er DC.
# S'exécute LOCALEMENT sur G2-DC1 (compte administrateur local).
# ============================================================

param(
    [string]$DomainName        = "g2-kahn.local",
    [string]$DomainNetbiosName = "G2-KAHN",
    [string]$ForestMode        = "WinThreshold",
    [string]$DomainMode        = "WinThreshold",
    [string]$DatabasePath      = "C:\Windows\NTDS",
    [string]$LogPath           = "C:\Windows\NTDS",
    [string]$SysvolPath        = "C:\Windows\SYSVOL"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Étape 1 — Rôle AD DS ──────────────────────────────────────
Write-Host "`n=== Installation du rôle AD-Domain-Services ===" -ForegroundColor Cyan
$feature = Get-WindowsFeature -Name AD-Domain-Services
if ($feature.Installed) {
    Write-Host "  [SKIP] Rôle AD DS déjà installé." -ForegroundColor Yellow
} else {
    Install-WindowsFeature AD-Domain-Services -IncludeManagementTools | Out-Null
    Write-Host "  [OK] Rôle AD DS installé." -ForegroundColor Green
}

# ── Étape 2 — Promotion forêt ─────────────────────────────────
# Idempotence : si la forêt existe déjà, on ne repromeut pas.
$alreadyDC = $false
try {
    Import-Module ActiveDirectory -ErrorAction Stop
    if (Get-ADDomain -ErrorAction Stop) { $alreadyDC = $true }
} catch { $alreadyDC = $false }

if ($alreadyDC) {
    Write-Host "  [SKIP] Ce serveur est déjà contrôleur du domaine '$DomainName'." -ForegroundColor Yellow
    return
}

Write-Host "`n=== Création de la forêt '$DomainName' ===" -ForegroundColor Cyan
$dsrm = Read-Host "Mot de passe DSRM (mode restauration des services d'annuaire)" -AsSecureString

Import-Module ADDSDeployment

Install-ADDSForest `
    -DomainName            $DomainName `
    -DomainNetbiosName     $DomainNetbiosName `
    -ForestMode            $ForestMode `
    -DomainMode            $DomainMode `
    -DatabasePath          $DatabasePath `
    -LogPath               $LogPath `
    -SysvolPath            $SysvolPath `
    -SafeModeAdministratorPassword $dsrm `
    -InstallDns:$true `
    -CreateDnsDelegation:$false `
    -NoRebootOnCompletion:$false `
    -Force:$true

Write-Host "  [OK] Forêt créée — le serveur va redémarrer." -ForegroundColor Green
