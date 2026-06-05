# ============================================================
#  01_Install-ADDS-Paris.ps1
#  Installe le rôle ADDS et promeut le serveur de Paris
#  en tant que contrôleur de domaine principal (nouveau forest).
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS
# ============================================================

param(
    [string]$DomainName    = "hygie31.local",
    [string]$DomainNetBIOS = "HYGIE31",
    [string]$ForestLevel   = "WinThreshold",
    [string]$DomainLevel   = "WinThreshold",
    [string]$ServerIP      = "10.10.1.10",
    [int]$Mask             = 24,
    [string]$Gateway       = "10.10.1.1",
    [string]$DNS1          = "127.0.0.1",
    [string]$DNS2          = "10.10.2.10"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== ÉTAPE 1 : Installation ADDS sur le site de Paris ===" -ForegroundColor Cyan

# ── 1.1 Configuration réseau statique ────────────────────────
Write-Host "`n[1.1] Configuration de l'adresse IP statique..." -ForegroundColor Yellow

$adapter = Get-NetAdapter | Where-Object { $_.Status -eq "Up" } | Select-Object -First 1
if (-not $adapter) {
    throw "Aucune carte réseau active trouvée."
}

$existingIP = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
              Where-Object { $_.IPAddress -eq $ServerIP }

if ($existingIP) {
    Write-Host "  IP $ServerIP déjà configurée — SKIP" -ForegroundColor Green
} else {
    # Supprime la config DHCP existante
    Remove-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue
    Remove-NetRoute -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue

    New-NetIPAddress -InterfaceIndex $adapter.ifIndex `
                     -IPAddress $ServerIP `
                     -PrefixLength $Mask `
                     -DefaultGateway $Gateway

    Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses @($DNS1, $DNS2)
    Write-Host "  IP configurée : $ServerIP/$Mask — OK" -ForegroundColor Green
}

# ── 1.2 Renommage du serveur ─────────────────────────────────
Write-Host "`n[1.2] Vérification du nom du serveur..." -ForegroundColor Yellow

$desiredName = "SRV-DC-PARIS"
if ($env:COMPUTERNAME -eq $desiredName) {
    Write-Host "  Nom déjà configuré : $desiredName — SKIP" -ForegroundColor Green
} else {
    Write-Host "  Renommage en $desiredName (redémarrage nécessaire)..." -ForegroundColor Yellow
    Rename-Computer -NewName $desiredName -Force
    Write-Host "  Redémarrez le serveur puis relancez ce script." -ForegroundColor Red
    exit 0
}

# ── 1.3 Installation du rôle ADDS ────────────────────────────
Write-Host "`n[1.3] Installation du rôle AD-Domain-Services..." -ForegroundColor Yellow

$feature = Get-WindowsFeature -Name AD-Domain-Services
if ($feature.Installed) {
    Write-Host "  Rôle ADDS déjà installé — SKIP" -ForegroundColor Green
} else {
    Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools
    Write-Host "  Rôle ADDS installé — OK" -ForegroundColor Green
}

# ── 1.4 Promotion en contrôleur de domaine ───────────────────
Write-Host "`n[1.4] Promotion en contrôleur de domaine (nouvelle forêt)..." -ForegroundColor Yellow

try {
    Get-ADDomain -ErrorAction Stop | Out-Null
    Write-Host "  Ce serveur est déjà un DC pour le domaine $(Get-ADDomain | Select-Object -ExpandProperty DNSRoot) — SKIP" -ForegroundColor Green
} catch {
    Write-Host "  Création de la forêt $DomainName..." -ForegroundColor Yellow
    Write-Host "  Saisissez le mot de passe DSRM :" -ForegroundColor Cyan

    $DSRMPassword = Read-Host -AsSecureString "Mot de passe DSRM"

    Install-ADDSForest `
        -DomainName $DomainName `
        -DomainNetBiosName $DomainNetBIOS `
        -ForestMode $ForestLevel `
        -DomainMode $DomainLevel `
        -InstallDns `
        -DatabasePath "C:\Windows\NTDS" `
        -LogPath "C:\Windows\NTDS" `
        -SysvolPath "C:\Windows\SYSVOL" `
        -SafeModeAdministratorPassword $DSRMPassword `
        -NoRebootOnCompletion:$false `
        -Force

    Write-Host "  Forêt $DomainName créée. Le serveur va redémarrer." -ForegroundColor Green
}

Write-Host "`n=== Fin de l'étape 1 ===" -ForegroundColor Cyan
