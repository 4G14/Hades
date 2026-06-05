# ============================================================
#  06_Configure-VPN.ps1
#  Génère la configuration VPN IPsec pour OPNsense
#  et vérifie la connectivité inter-sites.
# ============================================================
#  Exécution : Depuis le poste d'administration (Paris)
#  Note : La configuration OPNsense se fait via l'interface web.
#         Ce script génère les paramètres et vérifie la connectivité.
# ============================================================

param(
    [string]$ParisPublicIP   = "203.0.113.1",
    [string]$NantesPublicIP  = "198.51.100.1",
    [string]$ParisSubnet     = "10.10.1.0/24",
    [string]$NantesSubnet    = "10.10.2.0/24",
    [string]$ParisGateway    = "10.10.1.1",
    [string]$NantesGateway   = "10.10.2.1",
    [string]$ParisDCIP       = "10.10.1.10",
    [string]$NantesDCIP      = "10.10.2.10"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== ÉTAPE 6 : Configuration VPN IPsec (OPNsense) ===" -ForegroundColor Cyan

# ── 6.1 Génération de la Pre-Shared Key ──────────────────────
Write-Host "`n[6.1] Génération d'une Pre-Shared Key sécurisée..." -ForegroundColor Yellow

$PSKLength = 32  # 256 bits
$chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%&*'
$rng = [System.Security.Cryptography.RNGCryptoServiceProvider]::new()
$bytes = New-Object byte[] $PSKLength
$rng.GetBytes($bytes)
$psk = -join ($bytes | ForEach-Object { $chars[$_ % $chars.Length] })
$rng.Dispose()

Write-Host "  PSK générée (32 caractères / 256 bits) — À conserver en lieu sûr !" -ForegroundColor Green
Write-Host "  PSK : $psk" -ForegroundColor Magenta
Write-Host ""

# ── 6.2 Paramètres de configuration OPNsense ─────────────────
Write-Host "[6.2] Paramètres de configuration VPN IPsec à appliquer sur OPNsense :" -ForegroundColor Yellow

$vpnConfig = @"

╔══════════════════════════════════════════════════════════════╗
║           CONFIGURATION VPN IPsec - Site de PARIS           ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  === Phase 1 (IKE) ===                                       ║
║  Interface           : WAN                                   ║
║  Remote Gateway      : $NantesPublicIP                       ║
║  Description         : VPN-Paris-Nantes                      ║
║  Authentication      : Mutual PSK                            ║
║  Pre-Shared Key      : [voir ci-dessus]                      ║
║  Encryption Algorithm: AES 256                               ║
║  Hash Algorithm      : SHA256                                ║
║  DH Key Group        : 14 (2048 bit)                         ║
║  Lifetime            : 28800 secondes                        ║
║  NAT Traversal       : Enable                                ║
║                                                              ║
║  === Phase 2 (ESP) ===                                       ║
║  Local Network       : $ParisSubnet (LAN subnet)             ║
║  Remote Network      : $NantesSubnet                         ║
║  Protocol            : ESP                                   ║
║  Encryption          : AES 256                               ║
║  Hash Algorithm      : SHA256                                ║
║  PFS Key Group       : 14 (2048 bit)                         ║
║  Lifetime            : 3600 secondes                         ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════════════════╗
║           CONFIGURATION VPN IPsec - Site de NANTES          ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  === Phase 1 (IKE) ===                                       ║
║  Interface           : WAN                                   ║
║  Remote Gateway      : $ParisPublicIP                        ║
║  Description         : VPN-Nantes-Paris                      ║
║  Authentication      : Mutual PSK                            ║
║  Pre-Shared Key      : [même clé que Paris]                  ║
║  Encryption Algorithm: AES 256                               ║
║  Hash Algorithm      : SHA256                                ║
║  DH Key Group        : 14 (2048 bit)                         ║
║  Lifetime            : 28800 secondes                        ║
║  NAT Traversal       : Enable                                ║
║                                                              ║
║  === Phase 2 (ESP) ===                                       ║
║  Local Network       : $NantesSubnet (LAN subnet)            ║
║  Remote Network      : $ParisSubnet                          ║
║  Protocol            : ESP                                   ║
║  Encryption          : AES 256                               ║
║  Hash Algorithm      : SHA256                                ║
║  PFS Key Group       : 14 (2048 bit)                         ║
║  Lifetime            : 3600 secondes                         ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝

"@

Write-Host $vpnConfig -ForegroundColor White

# ── 6.3 Règles de pare-feu requises ──────────────────────────
Write-Host "[6.3] Règles de pare-feu OPNsense requises :" -ForegroundColor Yellow

$firewallRules = @"

  === Règles sur l'interface IPsec (les deux sites) ===
  ┌────────────────────────────────────────────────────────┐
  │ Action : Pass                                          │
  │ Interface : IPsec                                      │
  │ Protocol : Any                                         │
  │ Source : $ParisSubnet / $NantesSubnet                  │
  │ Destination : $NantesSubnet / $ParisSubnet             │
  │ Description : Allow VPN traffic between sites          │
  └────────────────────────────────────────────────────────┘

  === Ports spécifiques à autoriser ===
  - TCP/UDP 53   (DNS)
  - TCP 88       (Kerberos)
  - TCP 135      (RPC)
  - TCP 389      (LDAP)
  - TCP 636      (LDAPS)
  - TCP 445      (SMB)
  - TCP 3268     (Global Catalog)
  - TCP 3269     (Global Catalog SSL)
  - TCP 5985     (WinRM HTTP)
  - TCP 5986     (WinRM HTTPS)
  - TCP 49152-65535 (RPC dynamique)

"@

Write-Host $firewallRules -ForegroundColor White

# ── 6.4 Tests de connectivité ─────────────────────────────────
Write-Host "[6.4] Tests de connectivité inter-sites..." -ForegroundColor Yellow

# Test ping vers le DC/RODC distant
$targets = @(
    @{ Name = "DC Paris";      IP = $ParisDCIP }
    @{ Name = "RODC Nantes";   IP = $NantesDCIP }
    @{ Name = "GW Paris";      IP = $ParisGateway }
    @{ Name = "GW Nantes";     IP = $NantesGateway }
)

foreach ($target in $targets) {
    $result = Test-Connection -ComputerName $target.IP -Count 2 -Quiet -ErrorAction SilentlyContinue
    if ($result) {
        Write-Host "  $($target.Name) ($($target.IP)) — JOIGNABLE" -ForegroundColor Green
    } else {
        Write-Host "  $($target.Name) ($($target.IP)) — INJOIGNABLE" -ForegroundColor Red
    }
}

# Test des ports AD critiques vers le DC Paris
Write-Host "`n  Test des ports AD critiques :" -ForegroundColor Yellow
$ports = @(53, 88, 135, 389, 445, 636, 3268, 5985)
foreach ($port in $ports) {
    try {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $tcp.Connect($ParisDCIP, $port)
        if ($tcp.Connected) {
            Write-Host "    Port $port sur $ParisDCIP — OUVERT" -ForegroundColor Green
            $tcp.Close()
        }
    } catch {
        Write-Host "    Port $port sur $ParisDCIP — FERMÉ/FILTRÉ" -ForegroundColor Red
    }
}

# ── 6.5 Export de la configuration ────────────────────────────
Write-Host "`n[6.5] Export de la configuration VPN..." -ForegroundColor Yellow

$exportPath = Join-Path $PSScriptRoot "..\data\VPN-Config.txt"
@"
=== Configuration VPN IPsec OPNsense ===
Généré le : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

Site Paris:
  IP Publique : $ParisPublicIP
  Subnet LAN  : $ParisSubnet
  
Site Nantes:
  IP Publique : $NantesPublicIP  
  Subnet LAN  : $NantesSubnet

Phase 1 (IKE):
  Encryption  : AES-256
  Hash        : SHA256
  DH Group    : 14 (2048 bit)
  Lifetime    : 28800s
  
Phase 2 (ESP):
  Encryption  : AES-256
  Hash        : SHA256
  PFS Group   : 14 (2048 bit)
  Lifetime    : 3600s

PSK : $psk
"@ | Set-Content -Path $exportPath -Encoding UTF8

Write-Host "  Configuration exportée dans $exportPath" -ForegroundColor Green

Write-Host "`n=== Fin de l'étape 6 ===" -ForegroundColor Cyan
