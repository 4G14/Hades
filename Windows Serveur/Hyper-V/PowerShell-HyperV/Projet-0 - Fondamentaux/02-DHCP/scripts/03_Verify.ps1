# ============================================================
# 03_Verify.ps1
# Vérifie l'état du serveur DHCP, l'autorisation AD et les étendues.
# S'exécute LOCALEMENT sur le serveur DHCP.
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

Write-Host "`n=== Serveurs DHCP autorisés dans AD ===" -ForegroundColor Cyan
Get-DhcpServerInDC | Format-Table -AutoSize

Write-Host "=== Étendues IPv4 ===" -ForegroundColor Cyan
Get-DhcpServerv4Scope | Select-Object ScopeId, Name, StartRange, EndRange, State | Format-Table -AutoSize

Write-Host "=== Options serveur (DNS / domaine) ===" -ForegroundColor Cyan
Get-DhcpServerv4OptionValue | Select-Object OptionId, Name, Value | Format-Table -AutoSize

Write-Host "=== Statistiques ===" -ForegroundColor Cyan
Get-DhcpServerv4ScopeStatistics | Format-Table -AutoSize
