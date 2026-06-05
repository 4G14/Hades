# ============================================================
#  04_Install-RODC-Nantes.ps1
#  Configure le serveur Core de Nantes et le promeut en RODC.
# ============================================================
#  Exécution : Localement sur SRV-RODC-NANTES (Windows Server Core)
#  Prérequis : Le DC Paris doit être opérationnel et joignable.
# ============================================================

param(
    [string]$DomainName   = "hygie31.local",
    [string]$ServerName   = "SRV-RODC-NANTES",
    [string]$SiteName     = "Nantes",
    [string]$ServerIP     = "10.10.2.10",
    [int]$Mask            = 24,
    [string]$Gateway      = "10.10.2.1",
    [string]$DNS1         = "10.10.1.10",
    [string]$DNS2         = "127.0.0.1",
    [string]$ParisIP      = "10.10.1.10"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== ÉTAPE 4 : Installation du RODC sur le site de Nantes ===" -ForegroundColor Cyan

# ── 4.1 Configuration réseau statique ────────────────────────
Write-Host "`n[4.1] Configuration de l'adresse IP statique..." -ForegroundColor Yellow

$adapter = Get-NetAdapter | Where-Object { $_.Status -eq "Up" } | Select-Object -First 1
if (-not $adapter) {
    throw "Aucune carte réseau active trouvée."
}

$existingIP = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
              Where-Object { $_.IPAddress -eq $ServerIP }

if ($existingIP) {
    Write-Host "  IP $ServerIP déjà configurée — SKIP" -ForegroundColor Green
} else {
    Remove-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue
    Remove-NetRoute -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -Confirm:$false -ErrorAction SilentlyContinue

    New-NetIPAddress -InterfaceIndex $adapter.ifIndex `
                     -IPAddress $ServerIP `
                     -PrefixLength $Mask `
                     -DefaultGateway $Gateway

    Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses @($DNS1, $DNS2)
    Write-Host "  IP configurée : $ServerIP/$Mask — OK" -ForegroundColor Green
}

# ── 4.2 Renommage du serveur ─────────────────────────────────
Write-Host "`n[4.2] Vérification du nom du serveur..." -ForegroundColor Yellow

if ($env:COMPUTERNAME -eq $ServerName) {
    Write-Host "  Nom déjà configuré : $ServerName — SKIP" -ForegroundColor Green
} else {
    Write-Host "  Renommage en $ServerName (redémarrage nécessaire)..." -ForegroundColor Yellow
    Rename-Computer -NewName $ServerName -Force -Restart
    exit 0
}

# ── 4.3 Test de connectivité vers le DC Paris ─────────────────
Write-Host "`n[4.3] Test de connectivité vers le DC Paris ($ParisIP)..." -ForegroundColor Yellow

$ping = Test-Connection -ComputerName $ParisIP -Count 3 -Quiet
if ($ping) {
    Write-Host "  Connectivité vers Paris OK" -ForegroundColor Green
} else {
    Write-Host "  ERREUR : Impossible de joindre le DC Paris ($ParisIP)." -ForegroundColor Red
    Write-Host "  Vérifiez la configuration réseau et le VPN." -ForegroundColor Red
    exit 1
}

# ── 4.4 Test de résolution DNS du domaine ─────────────────────
Write-Host "`n[4.4] Résolution DNS du domaine $DomainName..." -ForegroundColor Yellow

try {
    $resolve = Resolve-DnsName -Name $DomainName -DnsOnly -ErrorAction Stop
    Write-Host "  Résolution DNS réussie : $($resolve[0].IPAddress)" -ForegroundColor Green
} catch {
    Write-Host "  ERREUR : Impossible de résoudre $DomainName." -ForegroundColor Red
    Write-Host "  Vérifiez que le DNS pointe vers $DNS1." -ForegroundColor Red
    exit 1
}

# ── 4.5 Installation du rôle ADDS ────────────────────────────
Write-Host "`n[4.5] Installation du rôle AD-Domain-Services..." -ForegroundColor Yellow

$feature = Get-WindowsFeature -Name AD-Domain-Services
if ($feature.Installed) {
    Write-Host "  Rôle ADDS déjà installé — SKIP" -ForegroundColor Green
} else {
    Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools
    Write-Host "  Rôle ADDS installé — OK" -ForegroundColor Green
}

# ── 4.6 Promotion en RODC ────────────────────────────────────
Write-Host "`n[4.6] Promotion en contrôleur de domaine en lecture seule (RODC)..." -ForegroundColor Yellow

try {
    Get-ADDomainController -Identity $ServerName -ErrorAction Stop | Out-Null
    Write-Host "  Ce serveur est déjà un DC — SKIP" -ForegroundColor Green
} catch {
    Write-Host "  Saisissez les identifiants d'un administrateur du domaine :" -ForegroundColor Cyan
    $domainCred = Get-Credential -Message "Identifiants administrateur $DomainName"

    Write-Host "  Saisissez le mot de passe DSRM :" -ForegroundColor Cyan
    $DSRMPassword = Read-Host -AsSecureString "Mot de passe DSRM"

    Install-ADDSDomainController `
        -DomainName $DomainName `
        -SiteName $SiteName `
        -ReadOnlyReplica `
        -InstallDns `
        -Credential $domainCred `
        -DatabasePath "C:\Windows\NTDS" `
        -LogPath "C:\Windows\NTDS" `
        -SysvolPath "C:\Windows\SYSVOL" `
        -SafeModeAdministratorPassword $DSRMPassword `
        -NoGlobalCatalog:$false `
        -ReplicationSourceDC "SRV-DC-PARIS.$DomainName" `
        -NoRebootOnCompletion:$false `
        -Force

    Write-Host "  RODC promu dans le site '$SiteName'. Le serveur va redémarrer." -ForegroundColor Green
}

# ── 4.7 Configuration de la politique de réplication de mots de passe ──
Write-Host "`n[4.7] Configuration de la Password Replication Policy (PRP)..." -ForegroundColor Yellow

try {
    # Autoriser le cache des mots de passe des utilisateurs de Nantes
    $rodcDN = (Get-ADDomainController -Identity $ServerName -ErrorAction SilentlyContinue).ComputerObjectDN

    if ($rodcDN) {
        # Ajouter le groupe Nantes à la Allowed List
        $nantesGroup = Get-ADGroup -Filter "Name -eq 'GG-Nantes-Users'" -ErrorAction SilentlyContinue
        if ($nantesGroup) {
            $allowedList = Get-ADDomainControllerPasswordReplicationPolicy -Identity $ServerName -Allowed -ErrorAction SilentlyContinue
            $isAlreadyAllowed = $allowedList | Where-Object { $_.SamAccountName -eq "GG-Nantes-Users" }

            if ($isAlreadyAllowed) {
                Write-Host "  GG-Nantes-Users déjà dans la Allowed List du RODC — SKIP" -ForegroundColor Green
            } else {
                Add-ADDomainControllerPasswordReplicationPolicy -Identity $ServerName -AllowedList "GG-Nantes-Users"
                Write-Host "  GG-Nantes-Users ajouté à la Allowed List du RODC — OK" -ForegroundColor Green
                Write-Host "  Les utilisateurs de Nantes pourront s'authentifier même en cas de coupure VPN." -ForegroundColor Cyan
            }
        } else {
            Write-Host "  INFO : Le groupe GG-Nantes-Users n'existe pas encore. Exécutez d'abord 03_Create-AD-Structure.ps1." -ForegroundColor Yellow
        }
    }
} catch {
    Write-Host "  INFO : La configuration PRP sera effectuée après le redémarrage du RODC." -ForegroundColor Yellow
}

Write-Host "`n=== Fin de l'étape 4 ===" -ForegroundColor Cyan
