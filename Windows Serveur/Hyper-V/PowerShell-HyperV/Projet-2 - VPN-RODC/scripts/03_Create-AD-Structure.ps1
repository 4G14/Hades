# ============================================================
#  03_Create-AD-Structure.ps1
#  Crée la structure AD : Sites, OUs, Groupes, Utilisateurs.
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS (après promotion DC)
# ============================================================

param(
    [string]$DomainDN      = "DC=hygie31,DC=local",
    [string]$DomainName    = "hygie31.local",
    [string]$UsersCsv      = "",
    [string]$GroupsCsv     = "",
    [string]$MembersCsv    = "",
    [string]$ParisSubnet   = "10.10.1.0/24",
    [string]$NantesSubnet  = "10.10.2.0/24"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

# Résolution des chemins CSV par défaut
if (-not $UsersCsv)   { $UsersCsv   = Join-Path $PSScriptRoot "..\data\Users.csv" }
if (-not $GroupsCsv)  { $GroupsCsv  = Join-Path $PSScriptRoot "..\data\Groups.csv" }
if (-not $MembersCsv) { $MembersCsv = Join-Path $PSScriptRoot "..\data\GroupMembers.csv" }

Write-Host "`n=== ÉTAPE 3 : Création de la structure Active Directory ===" -ForegroundColor Cyan

# ── 3.1 Création des sites AD ────────────────────────────────
Write-Host "`n[3.1] Création des sites Active Directory..." -ForegroundColor Yellow

$sites = @(
    @{ Name = "Paris";  Subnet = $ParisSubnet;  Description = "Site principal - Siège Paris" }
    @{ Name = "Nantes"; Subnet = $NantesSubnet; Description = "Site secondaire - Agence Nantes" }
)

foreach ($site in $sites) {
    # Création du site
    $existingSite = Get-ADReplicationSite -Filter "Name -eq '$($site.Name)'" -ErrorAction SilentlyContinue
    if ($existingSite) {
        Write-Host "  Site '$($site.Name)' existe déjà — SKIP" -ForegroundColor Green
    } else {
        New-ADReplicationSite -Name $site.Name -Description $site.Description
        Write-Host "  Site '$($site.Name)' créé — OK" -ForegroundColor Green
    }

    # Création du sous-réseau associé
    $existingSubnet = Get-ADReplicationSubnet -Filter "Name -eq '$($site.Subnet)'" -ErrorAction SilentlyContinue
    if ($existingSubnet) {
        Write-Host "  Sous-réseau '$($site.Subnet)' existe déjà — SKIP" -ForegroundColor Green
    } else {
        New-ADReplicationSubnet -Name $site.Subnet -Site $site.Name -Description "Subnet $($site.Name)"
        Write-Host "  Sous-réseau '$($site.Subnet)' → site '$($site.Name)' — OK" -ForegroundColor Green
    }
}

# Création du lien inter-sites
$linkName = "Paris-Nantes"
$existingLink = Get-ADReplicationSiteLink -Filter "Name -eq '$linkName'" -ErrorAction SilentlyContinue
if ($existingLink) {
    Write-Host "  Lien inter-sites '$linkName' existe déjà — SKIP" -ForegroundColor Green
} else {
    New-ADReplicationSiteLink -Name $linkName `
        -SitesIncluded @("Paris", "Nantes") `
        -Cost 100 `
        -ReplicationFrequencyInMinutes 15 `
        -InterSiteTransportProtocol IP
    Write-Host "  Lien inter-sites '$linkName' créé (réplication toutes les 15 min) — OK" -ForegroundColor Green
}

# Déplacement du DC Paris dans le site Paris
try {
    $parisServer = Get-ADDomainController -Identity "SRV-DC-PARIS" -ErrorAction SilentlyContinue
    if ($parisServer -and $parisServer.Site -ne "Paris") {
        Move-ADDirectoryServer -Identity "SRV-DC-PARIS" -Site "Paris"
        Write-Host "  SRV-DC-PARIS déplacé vers le site 'Paris' — OK" -ForegroundColor Green
    }
} catch {
    Write-Host "  INFO : Le déplacement du DC sera effectué après la réplication." -ForegroundColor Yellow
}

# Suppression du site par défaut (Default-First-Site-Name) si les sites custom existent
$defaultSite = Get-ADReplicationSite -Filter "Name -eq 'Default-First-Site-Name'" -ErrorAction SilentlyContinue
if ($defaultSite) {
    Write-Host "  INFO : Le site 'Default-First-Site-Name' sera supprimé manuellement après migration des DCs." -ForegroundColor Yellow
}

# ── 3.2 Création des Unités d'Organisation ───────────────────
Write-Host "`n[3.2] Création des OUs..." -ForegroundColor Yellow

$OUs = @(
    "OU=Paris,$DomainDN"
    "OU=Nantes,$DomainDN"
    "OU=Utilisateurs,OU=Paris,$DomainDN"
    "OU=Utilisateurs,OU=Nantes,$DomainDN"
    "OU=Ordinateurs,OU=Paris,$DomainDN"
    "OU=Ordinateurs,OU=Nantes,$DomainDN"
    "OU=Groupes,OU=Paris,$DomainDN"
    "OU=Groupes,OU=Nantes,$DomainDN"
    "OU=Service-IT,OU=Paris,$DomainDN"
)

foreach ($ou in $OUs) {
    try {
        Get-ADOrganizationalUnit -Identity $ou -ErrorAction Stop | Out-Null
        Write-Host "  $ou — existe déjà" -ForegroundColor Green
    } catch {
        # Extraire le nom de l'OU à partir du DN
        $ouName = ($ou -split ",")[0] -replace "OU=", ""
        $parentDN = ($ou -split ",", 2)[1]
        New-ADOrganizationalUnit -Name $ouName -Path $parentDN -ProtectedFromAccidentalDeletion $true
        Write-Host "  $ou — créé" -ForegroundColor Green
    }
}

# ── 3.3 Création des groupes ─────────────────────────────────
Write-Host "`n[3.3] Création des groupes depuis $GroupsCsv..." -ForegroundColor Yellow

$groups = Import-Csv -Path $GroupsCsv -Delimiter ","

foreach ($group in $groups) {
    $existingGroup = Get-ADGroup -Filter "Name -eq '$($group.GroupName)'" -ErrorAction SilentlyContinue
    if ($existingGroup) {
        Write-Host "  $($group.GroupName) — existe déjà" -ForegroundColor Green
        continue
    }

    $groupPath = if ($group.Site -eq "Paris") {
        "OU=Groupes,OU=Paris,$DomainDN"
    } else {
        "OU=Groupes,OU=Nantes,$DomainDN"
    }

    $groupScope = switch ($group.Scope) {
        "Global"      { "Global" }
        "DomainLocal" { "DomainLocal" }
        "Universal"   { "Universal" }
        default       { "Global" }
    }

    New-ADGroup -Name $group.GroupName `
                -SamAccountName $group.GroupName `
                -GroupScope $groupScope `
                -GroupCategory Security `
                -Path $groupPath `
                -Description $group.Description

    Write-Host "  $($group.GroupName) ($groupScope) — créé dans $groupPath" -ForegroundColor Green
}

# ── 3.4 Création des utilisateurs ────────────────────────────
Write-Host "`n[3.4] Création des utilisateurs depuis $UsersCsv..." -ForegroundColor Yellow

$users = Import-Csv -Path $UsersCsv -Delimiter ","

foreach ($user in $users) {
    $existingUser = Get-ADUser -Filter "SamAccountName -eq '$($user.SamAccountName)'" -ErrorAction SilentlyContinue
    if ($existingUser) {
        Write-Host "  $($user.SamAccountName) — existe déjà" -ForegroundColor Green
        continue
    }

    $userPath = if ($user.Site -eq "Paris") {
        "OU=Utilisateurs,OU=Paris,$DomainDN"
    } else {
        "OU=Utilisateurs,OU=Nantes,$DomainDN"
    }

    $securePassword = ConvertTo-SecureString $user.MotDePasse -AsPlainText -Force

    New-ADUser -SamAccountName $user.SamAccountName `
               -UserPrincipalName "$($user.SamAccountName)@$DomainName" `
               -Name "$($user.Prenom) $($user.Nom)" `
               -GivenName $user.Prenom `
               -Surname $user.Nom `
               -DisplayName "$($user.Prenom) $($user.Nom)" `
               -Title $user.Titre `
               -Department $user.Service `
               -Office $user.Site `
               -Path $userPath `
               -AccountPassword $securePassword `
               -Enabled $true `
               -ChangePasswordAtLogon $true `
               -PasswordNeverExpires $false

    Write-Host "  $($user.SamAccountName) ($($user.Prenom) $($user.Nom)) — créé dans $userPath" -ForegroundColor Green
}

# ── 3.5 Ajout des utilisateurs aux groupes ───────────────────
Write-Host "`n[3.5] Affectation des utilisateurs aux groupes depuis $MembersCsv..." -ForegroundColor Yellow

$members = Import-Csv -Path $MembersCsv -Delimiter ","

foreach ($member in $members) {
    try {
        $isMember = Get-ADGroupMember -Identity $member.GroupName -ErrorAction Stop |
                    Where-Object { $_.SamAccountName -eq $member.SamAccountName }

        if ($isMember) {
            Write-Host "  $($member.SamAccountName) → $($member.GroupName) — déjà membre" -ForegroundColor Green
        } else {
            Add-ADGroupMember -Identity $member.GroupName -Members $member.SamAccountName
            Write-Host "  $($member.SamAccountName) → $($member.GroupName) — ajouté" -ForegroundColor Green
        }
    } catch {
        Write-Host "  ERREUR : $($member.SamAccountName) → $($member.GroupName) : $($_.Exception.Message)" -ForegroundColor Red
    }
}

# ── 3.6 Résumé ───────────────────────────────────────────────
Write-Host "`n[3.6] Résumé de la structure AD :" -ForegroundColor Yellow
Write-Host "  Sites       : $(( Get-ADReplicationSite -Filter * | Measure-Object ).Count)" -ForegroundColor Cyan
Write-Host "  OUs         : $(( Get-ADOrganizationalUnit -Filter * | Measure-Object ).Count)" -ForegroundColor Cyan
Write-Host "  Groupes     : $(( Get-ADGroup -Filter * -SearchBase $DomainDN | Where-Object { $_.DistinguishedName -notlike '*Builtin*' -and $_.DistinguishedName -notlike '*Users,DC=*' } | Measure-Object ).Count) (hors built-in)" -ForegroundColor Cyan
Write-Host "  Utilisateurs: $(( Get-ADUser -Filter * -SearchBase $DomainDN | Where-Object { $_.SamAccountName -notin @('Administrator','Guest','krbtgt','DefaultAccount') } | Measure-Object ).Count) (hors built-in)" -ForegroundColor Cyan

Write-Host "`n=== Fin de l'étape 3 ===" -ForegroundColor Cyan
