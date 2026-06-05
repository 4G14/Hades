# ============================================================
# 04_Verify.ps1
# Vérifications post-déploiement de la forêt et de la réplication.
# S'exécute LOCALEMENT sur un contrôleur de domaine.
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

Import-Module ActiveDirectory -ErrorAction SilentlyContinue

Write-Host "`n=== Contrôleurs de domaine ===" -ForegroundColor Cyan
Get-ADDomainController -Filter * |
    Select-Object HostName, IPv4Address, IsGlobalCatalog, Site |
    Format-Table -AutoSize

Write-Host "=== Niveaux fonctionnels ===" -ForegroundColor Cyan
Get-ADForest | Select-Object Name, ForestMode | Format-Table -AutoSize
Get-ADDomain | Select-Object DNSRoot, NetBIOSName, DomainMode | Format-Table -AutoSize

Write-Host "=== Résumé de réplication ===" -ForegroundColor Cyan
repadmin /replsummary
