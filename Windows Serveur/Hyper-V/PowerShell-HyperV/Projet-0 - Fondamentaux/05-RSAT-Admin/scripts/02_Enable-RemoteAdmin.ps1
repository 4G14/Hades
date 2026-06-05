# ============================================================
# 02_Enable-RemoteAdmin.ps1
# Active la gestion distante PowerShell (WinRM) et déclare les
# hôtes de confiance pour piloter les serveurs du lab.
# ============================================================

param(
    [string[]]$TrustedHosts = @("10.31.2.11", "10.31.2.12", "10.31.2.254")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Activation de PSRemoting (WinRM) ===" -ForegroundColor Cyan
Enable-PSRemoting -Force | Out-Null
Write-Host "  [OK] PSRemoting activé." -ForegroundColor Green

Write-Host "`n=== Déclaration des TrustedHosts ===" -ForegroundColor Cyan
$value = $TrustedHosts -join ","
Set-Item WSMan:\localhost\Client\TrustedHosts -Value $value -Force
Write-Host "  [OK] TrustedHosts = $value" -ForegroundColor Green

Write-Host "`n--- Vérification ---" -ForegroundColor Cyan
Get-Item WSMan:\localhost\Client\TrustedHosts | Select-Object Name, Value | Format-Table -AutoSize

Write-Host "`n[i] Exemples d'administration distante :" -ForegroundColor Cyan
Write-Host "    dsa.msc                          # Utilisateurs et ordinateurs AD (via RSAT)" -ForegroundColor Gray
Write-Host "    Enter-PSSession -ComputerName 10.31.2.11 -Credential (Get-Credential)" -ForegroundColor Gray
Write-Host "    Invoke-Command -ComputerName 10.31.2.11 -ScriptBlock { Get-Service }" -ForegroundColor Gray
