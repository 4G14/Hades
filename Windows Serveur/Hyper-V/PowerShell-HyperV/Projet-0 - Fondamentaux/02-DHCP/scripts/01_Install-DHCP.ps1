# ============================================================
# 01_Install-DHCP.ps1
# Installe le rôle DHCP, crée les groupes de sécurité et
# autorise le serveur dans Active Directory.
# S'exécute LOCALEMENT sur le serveur DHCP (joint au domaine).
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$ServerFQDN = "$($env:COMPUTERNAME).$($env:USERDNSDOMAIN)"

Write-Host "`n=== Installation du rôle DHCP sur $ServerFQDN ===" -ForegroundColor Cyan

# ── Étape 1 — Rôle DHCP ───────────────────────────────────────
if ((Get-WindowsFeature -Name DHCP).Installed) {
    Write-Host "  [SKIP] Rôle DHCP déjà installé." -ForegroundColor Yellow
} else {
    Install-WindowsFeature -Name DHCP -IncludeManagementTools | Out-Null
    Write-Host "  [OK] Rôle DHCP installé." -ForegroundColor Green
}

# ── Étape 2 — Groupes de sécurité ─────────────────────────────
Write-Host "  Création des groupes de sécurité DHCP..." -ForegroundColor Cyan
Add-DhcpServerSecurityGroup -ComputerName $ServerFQDN
Restart-Service DHCPServer -Force

# ── Étape 3 — Autorisation dans AD ────────────────────────────
$serverIp = (Get-NetIPAddress -AddressFamily IPv4 |
             Where-Object { $_.InterfaceAlias -notlike "*Loopback*" } |
             Select-Object -First 1).IPAddress

$alreadyAuth = Get-DhcpServerInDC -ErrorAction SilentlyContinue |
               Where-Object { $_.DnsName -eq $ServerFQDN }
if ($alreadyAuth) {
    Write-Host "  [SKIP] Serveur déjà autorisé dans AD." -ForegroundColor Yellow
} else {
    try {
        Add-DhcpServerInDC -DnsName $ServerFQDN -IPAddress $serverIp -ErrorAction Stop
        Write-Host "  [OK] Serveur autorisé dans AD ($serverIp)." -ForegroundColor Green
    } catch {
        Write-Warning "  Autorisation échouée — droits Admin du domaine requis. $($_.Exception.Message)"
    }
}

# ── Étape 4 — Marque la post-config comme terminée ────────────
Set-ItemProperty -Path "registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ServerManager\Roles\12" `
                 -Name ConfigurationState -Value 2 -ErrorAction SilentlyContinue

Write-Host "  [OK] Installation DHCP terminée." -ForegroundColor Green
