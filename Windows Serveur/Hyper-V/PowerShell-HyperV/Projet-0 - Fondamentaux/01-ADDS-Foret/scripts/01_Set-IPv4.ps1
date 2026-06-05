# ============================================================
# 01_Set-IPv4.ps1
# Configure l'adressage IPv4 statique et le DNS d'un serveur.
# S'exécute LOCALEMENT sur le serveur cible (G2-DC1 ou G2-DC2).
# ============================================================

param(
    [string]$InterfaceAlias = "Ethernet",
    [string]$IPAddress      = "10.31.2.11",
    [int]   $PrefixLength   = 24,
    [string]$Gateway        = "10.31.2.1",
    [string[]]$DnsServers   = @("127.0.0.1")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Configuration IPv4 sur '$InterfaceAlias' ===" -ForegroundColor Cyan

# Affiche l'interface ciblée
Get-NetAdapter -Name $InterfaceAlias | Select-Object Name, Status, MacAddress, LinkSpeed | Format-Table -AutoSize

# Supprime l'ancienne IP / route si présentes (idempotence)
$existing = Get-NetIPAddress -InterfaceAlias $InterfaceAlias -AddressFamily IPv4 -ErrorAction SilentlyContinue |
            Where-Object { $_.IPAddress -eq $IPAddress }
if ($existing) {
    Write-Host "  [SKIP] $IPAddress déjà configurée sur $InterfaceAlias." -ForegroundColor Yellow
} else {
    # Nettoie une éventuelle configuration manuelle conflictuelle
    Get-NetIPAddress -InterfaceAlias $InterfaceAlias -AddressFamily IPv4 -ErrorAction SilentlyContinue |
        Where-Object { $_.PrefixOrigin -eq "Manual" } |
        Remove-NetIPAddress -Confirm:$false -ErrorAction SilentlyContinue

    New-NetIPAddress `
        -InterfaceAlias $InterfaceAlias `
        -IPAddress $IPAddress `
        -PrefixLength $PrefixLength `
        -DefaultGateway $Gateway | Out-Null
    Write-Host "  [OK] IP $IPAddress/$PrefixLength — GW $Gateway." -ForegroundColor Green
}

# DNS
Set-DnsClientServerAddress -InterfaceAlias $InterfaceAlias -ServerAddresses $DnsServers
Write-Host "  [OK] DNS : $($DnsServers -join ', ')." -ForegroundColor Green

Write-Host "`n--- Résultat ---" -ForegroundColor Cyan
Get-NetIPConfiguration -InterfaceAlias $InterfaceAlias
