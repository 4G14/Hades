<#
.SYNOPSIS
    Audit complet du domaine Active Directory pour cartographie.
.DESCRIPTION
    Collecte l'ensemble des informations AD : forêt, domaines, sites, sous-réseaux,
    contrôleurs de domaine, OUs, utilisateurs, groupes, ordinateurs, GPOs,
    relations d'approbation, réplication, schéma, FSMO, DNS AD-intégré, etc.
    Nécessite le module RSAT ActiveDirectory.
.PARAMETER OutputPath
    Dossier racine de sortie.
.EXAMPLE
    .\audit.ad.ps1
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\Audit_AD"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

# --- Encodage UTF-8 pour la console et les fichiers ---
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'
$PSDefaultParameterValues['Export-Csv:Encoding'] = 'utf8'

# --- Compatibilité PowerShell 7+ : ajout du chemin des modules RSAT (Windows PowerShell 5.1) ---
$winPSModulePath = "$env:SystemRoot\system32\WindowsPowerShell\v1.0\Modules"
if (($PSVersionTable.PSVersion.Major -ge 7) -and ($env:PSModulePath -notlike "*$winPSModulePath*")) {
    $env:PSModulePath = "$env:PSModulePath;$winPSModulePath"
}

# --- Vérification du module RSAT ActiveDirectory ---
if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    Write-Host "[ERREUR] Le module 'ActiveDirectory' n'est pas installé." -ForegroundColor Red
    Write-Host "Ce module fait partie des RSAT (Remote Server Administration Tools)." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour l'installer (admin requis) :" -ForegroundColor Cyan
    Write-Host "  # Windows 10/11 :" -ForegroundColor Gray
    Write-Host '  Add-WindowsCapability -Online -Name Rsat.ActiveDirectory.DS-LDS.Tools~~~~0.0.1.0' -ForegroundColor White
    Write-Host "  # Windows Server :" -ForegroundColor Gray
    Write-Host '  Install-WindowsFeature -Name RSAT-AD-PowerShell' -ForegroundColor White
    return
}
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Import-Module ActiveDirectory -ErrorAction Stop -SkipEditionCheck
} else {
    Import-Module ActiveDirectory -ErrorAction Stop
}

# Vérification optionnelle du module GroupPolicy
$hasGPO = $false
if (Get-Module -ListAvailable -Name GroupPolicy) {
    if ($PSVersionTable.PSVersion.Major -ge 7) {
        Import-Module GroupPolicy -ErrorAction SilentlyContinue -SkipEditionCheck
    } else {
        Import-Module GroupPolicy -ErrorAction SilentlyContinue
    }
    $hasGPO = $true
} else {
    Write-Host "[WARN] Module 'GroupPolicy' absent. Les GPOs ne seront pas auditées." -ForegroundColor Yellow
    Write-Host '  Add-WindowsCapability -Online -Name Rsat.GroupPolicy.Management.Tools~~~~0.0.1.0' -ForegroundColor Gray
}

# --- Initialisation ---
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$exportDir = Join-Path $OutputPath $timestamp
New-Item -ItemType Directory -Path $exportDir -Force | Out-Null
$logFile = Join-Path $exportDir "_audit_ad.log"

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $entry = "[{0}] [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    $entry | Tee-Object -FilePath $logFile -Append
}

function Export-ToCsv {
    param($Data, [string]$Name)
    if ($null -eq $Data -or @($Data).Count -eq 0) {
        Write-Log "  Aucune donnée pour $Name" "WARN"
        return
    }
    $file = Join-Path $exportDir "${Name}.csv"
    $Data | Export-Csv -Path $file -NoTypeInformation -Encoding UTF8 -Delimiter ";"
    Write-Log "  Exporté : $file ($(@($Data).Count) lignes)"
}

Write-Log "=== Audit Active Directory - Début ==="

# ========================================================================
# 1. FORÊT
# ========================================================================
Write-Log "1. Informations de la forêt..."
try {
    $forest = Get-ADForest
    $forestInfo = [PSCustomObject]@{
        Name                = $forest.Name
        ForestMode          = $forest.ForestMode
        RootDomain          = $forest.RootDomain
        Domains             = ($forest.Domains -join ', ')
        GlobalCatalogs      = ($forest.GlobalCatalogs -join ', ')
        Sites               = ($forest.Sites -join ', ')
        SchemaMaster        = $forest.SchemaMaster
        DomainNamingMaster  = $forest.DomainNamingMaster
        SPNSuffixes         = ($forest.SPNSuffixes -join ', ')
        UPNSuffixes         = ($forest.UPNSuffixes -join ', ')
    }
    Export-ToCsv -Data $forestInfo -Name "01_Forest"
} catch { Write-Log "  Erreur Forest : $_" "ERROR" }

# ========================================================================
# 2. DOMAINE
# ========================================================================
Write-Log "2. Informations du domaine..."
try {
    $domain = Get-ADDomain
    $domainInfo = [PSCustomObject]@{
        Name                    = $domain.Name
        DNSRoot                 = $domain.DNSRoot
        NetBIOSName             = $domain.NetBIOSName
        DomainMode              = $domain.DomainMode
        DomainSID               = $domain.DomainSID.Value
        PDCEmulator             = $domain.PDCEmulator
        RIDMaster               = $domain.RIDMaster
        InfrastructureMaster    = $domain.InfrastructureMaster
        ParentDomain            = $domain.ParentDomain
        ChildDomains            = ($domain.ChildDomains -join ', ')
        Forest                  = $domain.Forest
        DistinguishedName       = $domain.DistinguishedName
        LinkedGroupPolicyObjects = ($domain.LinkedGroupPolicyObjects -join ', ')
        AllowedDNSSuffixes      = ($domain.AllowedDNSSuffixes -join ', ')
    }
    Export-ToCsv -Data $domainInfo -Name "02_Domain"
} catch { Write-Log "  Erreur Domain : $_" "ERROR" }

# ========================================================================
# 3. RÔLES FSMO
# ========================================================================
Write-Log "3. Rôles FSMO..."
try {
    $fsmo = [PSCustomObject]@{
        SchemaMaster          = $forest.SchemaMaster
        DomainNamingMaster    = $forest.DomainNamingMaster
        PDCEmulator           = $domain.PDCEmulator
        RIDMaster             = $domain.RIDMaster
        InfrastructureMaster  = $domain.InfrastructureMaster
    }
    Export-ToCsv -Data $fsmo -Name "03_FSMO_Roles"
} catch { Write-Log "  Erreur FSMO : $_" "ERROR" }

# ========================================================================
# 4. CONTRÔLEURS DE DOMAINE
# ========================================================================
Write-Log "4. Contrôleurs de domaine..."
try {
    $dcs = Get-ADDomainController -Filter * |
        Select-Object Name, HostName, IPv4Address, IPv6Address, Site, Domain, Forest,
            IsGlobalCatalog, IsReadOnly, OperatingSystem, OperatingSystemVersion,
            OperatingSystemServicePack, Enabled,
            @{N='OperationMasterRoles';E={$_.OperationMasterRoles -join ', '}},
            @{N='Partitions';E={$_.Partitions -join ', '}}
    Export-ToCsv -Data $dcs -Name "04_Domain_Controllers"
} catch { Write-Log "  Erreur DCs : $_" "ERROR" }

# ========================================================================
# 5. SITES & SOUS-RÉSEAUX
# ========================================================================
Write-Log "5. Sites AD..."
try {
    $sites = Get-ADReplicationSite -Filter * |
        Select-Object Name, Description,
            @{N='Subnets';E={($_ | Get-ADReplicationSubnet | Select-Object -ExpandProperty Name) -join ', '}},
            @{N='SiteLinks';E={
                (Get-ADReplicationSiteLink -Filter "SitesIncluded -eq '$($_.DistinguishedName)'" -ErrorAction SilentlyContinue |
                    Select-Object -ExpandProperty Name) -join ', '
            }}
    Export-ToCsv -Data $sites -Name "05_Sites"
} catch { Write-Log "  Erreur Sites : $_" "ERROR" }

Write-Log "5b. Sous-réseaux AD..."
try {
    $subnets = Get-ADReplicationSubnet -Filter * |
        Select-Object Name, Site, Location, Description
    Export-ToCsv -Data $subnets -Name "05_Subnets"
} catch { Write-Log "  Erreur Subnets : $_" "ERROR" }

Write-Log "5c. Site Links..."
try {
    $siteLinks = Get-ADReplicationSiteLink -Filter * |
        Select-Object Name, Cost, ReplicationFrequencyInMinutes, Description,
            @{N='SitesIncluded';E={$_.SitesIncluded -join ', '}}
    Export-ToCsv -Data $siteLinks -Name "05_SiteLinks"
} catch { Write-Log "  Erreur SiteLinks : $_" "ERROR" }

# ========================================================================
# 6. RÉPLICATION
# ========================================================================
Write-Log "6. État de réplication..."
try {
    $replPartners = Get-ADReplicationPartnerMetadata -Target * -Scope Domain |
        Select-Object Server, Partner, PartnerType, ConsecutiveReplicationFailures,
            LastReplicationAttempt, LastReplicationResult, LastReplicationSuccess,
            @{N='Partition';E={$_.Partition}}
    Export-ToCsv -Data $replPartners -Name "06_Replication_Partners"
} catch { Write-Log "  Erreur Replication Partners : $_" "ERROR" }

try {
    $replFailures = Get-ADReplicationFailure -Target * -Scope Domain |
        Select-Object Server, Partner, ConsecutiveReplicationFailures,
            FirstFailureTime, LastError, FailureType
    Export-ToCsv -Data $replFailures -Name "06_Replication_Failures"
} catch { Write-Log "  Erreur Replication Failures : $_" "ERROR" }

# ========================================================================
# 7. RELATIONS D'APPROBATION (TRUSTS)
# ========================================================================
Write-Log "7. Relations d'approbation..."
try {
    $trusts = Get-ADTrust -Filter * |
        Select-Object Name, Source, Target, Direction, TrustType,
            DisallowTransivity, ForestTransitive, IntraForest,
            IsTreeParent, IsTreeRoot, SelectiveAuthentication,
            SIDFilteringForestAware, SIDFilteringQuarantined,
            TGTDelegation, UplevelOnly
    Export-ToCsv -Data $trusts -Name "07_Trusts"
} catch { Write-Log "  Erreur Trusts : $_" "ERROR" }

# ========================================================================
# 8. UNITÉS D'ORGANISATION (OUs)
# ========================================================================
Write-Log "8. Unités d'organisation..."
try {
    $ous = Get-ADOrganizationalUnit -Filter * -Properties * |
        Select-Object Name, DistinguishedName, Description, Created, Modified,
            ProtectedFromAccidentalDeletion, ManagedBy,
            @{N='LinkedGroupPolicyObjects';E={$_.LinkedGroupPolicyObjects -join ', '}},
            @{N='Depth';E={($_.DistinguishedName -split ',' | Where-Object { $_ -match '^OU=' }).Count}}
    Export-ToCsv -Data $ous -Name "08_OUs"
} catch { Write-Log "  Erreur OUs : $_" "ERROR" }

# ========================================================================
# 9. UTILISATEURS
# ========================================================================
Write-Log "9. Utilisateurs..."
try {
    $users = Get-ADUser -Filter * -Properties DisplayName, EmailAddress, Title, Department,
        Company, Manager, MemberOf, Enabled, LockedOut, PasswordExpired,
        PasswordNeverExpires, PasswordLastSet, LastLogonDate, Created, Modified,
        CannotChangePassword, AccountExpirationDate, Description,
        DistinguishedName, SID, UserPrincipalName, SamAccountName,
        whenCreated, whenChanged, logonCount, badPwdCount, badPasswordTime,
        pwdLastSet, ServicePrincipalName, AdminCount |
        Select-Object SamAccountName, DisplayName, UserPrincipalName, EmailAddress,
            Enabled, LockedOut,
            @{N='OU';E={($_.DistinguishedName -split ',',2)[1]}},
            Title, Department, Company,
            @{N='Manager';E={if($_.Manager){($_.Manager -split ',')[0] -replace 'CN='}}},
            Description,
            PasswordExpired, PasswordNeverExpires, CannotChangePassword,
            @{N='PasswordLastSet';E={$_.PasswordLastSet}},
            @{N='LastLogonDate';E={$_.LastLogonDate}},
            AccountExpirationDate,
            @{N='MemberOfCount';E={@($_.MemberOf).Count}},
            @{N='MemberOf';E={($_.MemberOf | ForEach-Object {($_ -split ',')[0] -replace 'CN='}) -join ', '}},
            @{N='HasSPN';E={[bool]$_.ServicePrincipalName}},
            @{N='AdminCount';E={$_.AdminCount}},
            @{N='SID';E={$_.SID.Value}},
            logonCount, badPwdCount,
            whenCreated, whenChanged,
            DistinguishedName
    Export-ToCsv -Data $users -Name "09_Users"
    Write-Log "  Nombre d'utilisateurs : $(@($users).Count)"
} catch { Write-Log "  Erreur Users : $_" "ERROR" }

# Utilisateurs privilégiés (AdminCount=1, groupes sensibles)
Write-Log "9b. Utilisateurs privilégiés..."
try {
    $privilegedGroups = @(
        "Domain Admins", "Enterprise Admins", "Schema Admins",
        "Administrators", "Backup Operators", "Account Operators",
        "Server Operators", "Print Operators",
        "Admins du domaine", "Administrateurs de l'entreprise",
        "Administrateurs du schéma", "Administrateurs"
    )
    $privUsers = @()
    foreach ($pg in $privilegedGroups) {
        try {
            $members = Get-ADGroupMember -Identity $pg -Recursive -ErrorAction SilentlyContinue |
                Where-Object { $_.objectClass -eq 'user' } |
                Select-Object Name, SamAccountName, distinguishedName,
                    @{N='PrivilegedGroup';E={$pg}}
            $privUsers += $members
        } catch { }
    }
    $privUsers = $privUsers | Sort-Object SamAccountName -Unique
    Export-ToCsv -Data $privUsers -Name "09_Privileged_Users"
} catch { Write-Log "  Erreur Privileged Users : $_" "ERROR" }

# Comptes inactifs (>90 jours)
Write-Log "9c. Comptes inactifs..."
try {
    $inactiveThreshold = (Get-Date).AddDays(-90)
    $inactive = $users | Where-Object {
        $_.Enabled -eq $true -and $_.LastLogonDate -and $_.LastLogonDate -lt $inactiveThreshold
    }
    Export-ToCsv -Data $inactive -Name "09_Inactive_Users_90d"
} catch { Write-Log "  Erreur Inactive Users : $_" "ERROR" }

# Comptes désactivés
Write-Log "9d. Comptes désactivés..."
try {
    $disabled = $users | Where-Object { $_.Enabled -eq $false }
    Export-ToCsv -Data $disabled -Name "09_Disabled_Users"
} catch { Write-Log "  Erreur Disabled Users : $_" "ERROR" }

# Comptes avec mot de passe n'expirant jamais
Write-Log "9e. Comptes mot de passe n'expire jamais..."
try {
    $pwdNeverExpires = $users | Where-Object { $_.PasswordNeverExpires -eq $true -and $_.Enabled -eq $true }
    Export-ToCsv -Data $pwdNeverExpires -Name "09_Password_Never_Expires"
} catch { Write-Log "  Erreur PwdNeverExpires : $_" "ERROR" }

# ========================================================================
# 10. GROUPES
# ========================================================================
Write-Log "10. Groupes..."
try {
    $groups = Get-ADGroup -Filter * -Properties Description, ManagedBy, Created, Modified,
        Members, MemberOf, GroupCategory, GroupScope, whenCreated, whenChanged, AdminCount |
        Select-Object Name, SamAccountName, GroupCategory, GroupScope, Description,
            @{N='ManagedBy';E={if($_.ManagedBy){($_.ManagedBy -split ',')[0] -replace 'CN='}}},
            @{N='MemberCount';E={@($_.Members).Count}},
            @{N='MemberOfCount';E={@($_.MemberOf).Count}},
            @{N='AdminCount';E={$_.AdminCount}},
            @{N='OU';E={($_.DistinguishedName -split ',',2)[1]}},
            whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $groups -Name "10_Groups"
    Write-Log "  Nombre de groupes : $(@($groups).Count)"
} catch { Write-Log "  Erreur Groups : $_" "ERROR" }

# Groupes vides
Write-Log "10b. Groupes vides..."
try {
    $emptyGroups = $groups | Where-Object { $_.MemberCount -eq 0 }
    Export-ToCsv -Data $emptyGroups -Name "10_Empty_Groups"
} catch { Write-Log "  Erreur Empty Groups : $_" "ERROR" }

# Appartenance détaillée des groupes sensibles
Write-Log "10c. Membres des groupes privilégiés..."
try {
    $groupMembership = @()
    foreach ($pg in $privilegedGroups) {
        try {
            $gm = Get-ADGroupMember -Identity $pg -ErrorAction SilentlyContinue |
                Select-Object Name, SamAccountName, objectClass, distinguishedName,
                    @{N='GroupName';E={$pg}}
            $groupMembership += $gm
        } catch { }
    }
    Export-ToCsv -Data $groupMembership -Name "10_Privileged_Group_Members"
} catch { Write-Log "  Erreur Privileged Group Members : $_" "ERROR" }

# ========================================================================
# 11. ORDINATEURS
# ========================================================================
Write-Log "11. Ordinateurs..."
try {
    $computers = Get-ADComputer -Filter * -Properties OperatingSystem, OperatingSystemVersion,
        OperatingSystemServicePack, IPv4Address, Enabled, LastLogonDate, Created, Modified,
        Description, ManagedBy, MemberOf, DNSHostName, ServicePrincipalName,
        whenCreated, whenChanged, PasswordLastSet |
        Select-Object Name, DNSHostName, IPv4Address, Enabled,
            OperatingSystem, OperatingSystemVersion, OperatingSystemServicePack,
            @{N='OU';E={($_.DistinguishedName -split ',',2)[1]}},
            Description,
            @{N='ManagedBy';E={if($_.ManagedBy){($_.ManagedBy -split ',')[0] -replace 'CN='}}},
            @{N='MemberOfCount';E={@($_.MemberOf).Count}},
            @{N='MemberOf';E={($_.MemberOf | ForEach-Object {($_ -split ',')[0] -replace 'CN='}) -join ', '}},
            LastLogonDate, PasswordLastSet,
            whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $computers -Name "11_Computers"
    Write-Log "  Nombre d'ordinateurs : $(@($computers).Count)"
} catch { Write-Log "  Erreur Computers : $_" "ERROR" }

# Synthèse par OS
Write-Log "11b. Synthèse par OS..."
try {
    $osSummary = $computers | Group-Object OperatingSystem |
        Select-Object @{N='OperatingSystem';E={$_.Name}}, Count |
        Sort-Object Count -Descending
    Export-ToCsv -Data $osSummary -Name "11_OS_Summary"
} catch { Write-Log "  Erreur OS Summary : $_" "ERROR" }

# Ordinateurs inactifs
Write-Log "11c. Ordinateurs inactifs (>90j)..."
try {
    $inactiveComputers = $computers | Where-Object {
        $_.Enabled -eq $true -and $_.LastLogonDate -and $_.LastLogonDate -lt $inactiveThreshold
    }
    Export-ToCsv -Data $inactiveComputers -Name "11_Inactive_Computers_90d"
} catch { Write-Log "  Erreur Inactive Computers : $_" "ERROR" }

# ========================================================================
# 12. STRATÉGIES DE GROUPE (GPOs)
# ========================================================================
if ($hasGPO) {
    Write-Log "12. GPOs..."
    try {
        $gpos = Get-GPO -All |
            Select-Object DisplayName, Id, GpoStatus, CreationTime, ModificationTime,
                @{N='Owner';E={$_.Owner}},
                @{N='UserVersionDS';E={$_.User.DSVersion}},
                @{N='UserVersionSysvol';E={$_.User.SysvolVersion}},
                @{N='ComputerVersionDS';E={$_.Computer.DSVersion}},
                @{N='ComputerVersionSysvol';E={$_.Computer.SysvolVersion}},
                Description, WmiFilter
        Export-ToCsv -Data $gpos -Name "12_GPOs"
        Write-Log "  Nombre de GPOs : $(@($gpos).Count)"
    } catch { Write-Log "  Erreur GPOs : $_" "ERROR" }

    # Liens GPO
    Write-Log "12b. Liens GPO..."
    try {
        $gpoLinks = @()
        # Liens sur le domaine
        $domainLinks = (Get-ADDomain).LinkedGroupPolicyObjects
        foreach ($link in $domainLinks) {
            $gpGuid = [regex]::Match($link, '\{(.+?)\}').Groups[1].Value
            try {
                $gp = Get-GPO -Guid $gpGuid -ErrorAction SilentlyContinue
                $gpoLinks += [PSCustomObject]@{
                    GPOName   = $gp.DisplayName
                    GPOId     = $gpGuid
                    LinkedTo  = $domain.DNSRoot
                    LinkType  = "Domain"
                }
            } catch { }
        }
        # Liens sur les OUs
        foreach ($ou in (Get-ADOrganizationalUnit -Filter * -Properties LinkedGroupPolicyObjects)) {
            foreach ($link in $ou.LinkedGroupPolicyObjects) {
                $gpGuid = [regex]::Match($link, '\{(.+?)\}').Groups[1].Value
                try {
                    $gp = Get-GPO -Guid $gpGuid -ErrorAction SilentlyContinue
                    $gpoLinks += [PSCustomObject]@{
                        GPOName   = $gp.DisplayName
                        GPOId     = $gpGuid
                        LinkedTo  = $ou.DistinguishedName
                        LinkType  = "OU"
                    }
                } catch { }
            }
        }
        Export-ToCsv -Data $gpoLinks -Name "12_GPO_Links"
    } catch { Write-Log "  Erreur GPO Links : $_" "ERROR" }

    # GPOs non liées
    Write-Log "12c. GPOs non liées..."
    try {
        $linkedGpoIds = $gpoLinks | Select-Object -ExpandProperty GPOId -Unique
        $unlinkedGpos = $gpos | Where-Object { $_.Id.Guid -notin $linkedGpoIds }
        Export-ToCsv -Data $unlinkedGpos -Name "12_Unlinked_GPOs"
    } catch { Write-Log "  Erreur Unlinked GPOs : $_" "ERROR" }
} else {
    Write-Log "12. GPOs - IGNORÉ (module GroupPolicy absent)" "WARN"
}

# ========================================================================
# 13. POLITIQUES DE MOT DE PASSE
# ========================================================================
Write-Log "13. Politiques de mot de passe..."
try {
    $defaultPwdPolicy = Get-ADDefaultDomainPasswordPolicy |
        Select-Object ComplexityEnabled, LockoutDuration, LockoutObservationWindow,
            LockoutThreshold, MaxPasswordAge, MinPasswordAge, MinPasswordLength,
            PasswordHistoryCount, ReversibleEncryptionEnabled
    Export-ToCsv -Data $defaultPwdPolicy -Name "13_Default_Password_Policy"
} catch { Write-Log "  Erreur Default Password Policy : $_" "ERROR" }

# Fine-Grained Password Policies
Write-Log "13b. Fine-Grained Password Policies..."
try {
    $fgpp = Get-ADFineGrainedPasswordPolicy -Filter * |
        Select-Object Name, Precedence, ComplexityEnabled, LockoutDuration,
            LockoutObservationWindow, LockoutThreshold, MaxPasswordAge,
            MinPasswordAge, MinPasswordLength, PasswordHistoryCount,
            ReversibleEncryptionEnabled,
            @{N='AppliesTo';E={($_.AppliesTo | ForEach-Object {($_ -split ',')[0] -replace 'CN='}) -join ', '}}
    Export-ToCsv -Data $fgpp -Name "13_FineGrained_Password_Policies"
} catch { Write-Log "  Erreur FGPP : $_" "ERROR" }

# ========================================================================
# 14. COMPTES DE SERVICE (SPN)
# ========================================================================
Write-Log "14. Comptes de service (SPN)..."
try {
    $spnAccounts = Get-ADUser -Filter {ServicePrincipalName -like "*"} -Properties ServicePrincipalName,
        Enabled, PasswordLastSet, LastLogonDate, Description, whenCreated |
        Select-Object SamAccountName, DisplayName, Enabled,
            @{N='SPNs';E={$_.ServicePrincipalName -join ', '}},
            @{N='SPNCount';E={@($_.ServicePrincipalName).Count}},
            PasswordLastSet, LastLogonDate, Description, whenCreated, DistinguishedName
    Export-ToCsv -Data $spnAccounts -Name "14_SPN_Accounts"
} catch { Write-Log "  Erreur SPN Accounts : $_" "ERROR" }

# Managed Service Accounts
Write-Log "14b. Managed Service Accounts..."
try {
    $msas = Get-ADServiceAccount -Filter * -Properties * |
        Select-Object Name, SamAccountName, Enabled, DNSHostName,
            @{N='PrincipalsAllowedToRetrieveManagedPassword';E={
                $_.PrincipalsAllowedToRetrieveManagedPassword -join ', '
            }},
            whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $msas -Name "14_Managed_Service_Accounts"
} catch { Write-Log "  Erreur MSAs : $_" "ERROR" }

# ========================================================================
# 15. OBJETS SUPPRIMÉS RÉCEMMENT (Tombstone)
# ========================================================================
Write-Log "15. Objets supprimés récemment..."
try {
    $deleted = Get-ADObject -Filter {isDeleted -eq $true} -IncludeDeletedObjects -Properties * |
        Select-Object Name, objectClass, whenCreated, whenChanged, isDeleted,
            @{N='LastKnownParent';E={$_.lastKnownParent}},
            DistinguishedName |
        Sort-Object whenChanged -Descending |
        Select-Object -First 500
    Export-ToCsv -Data $deleted -Name "15_Deleted_Objects"
} catch { Write-Log "  Erreur Deleted Objects : $_" "ERROR" }

# ========================================================================
# 16. CORBEILLE AD (si activée)
# ========================================================================
Write-Log "16. Corbeille AD..."
try {
    $recycleBinEnabled = (Get-ADOptionalFeature -Filter {Name -eq 'Recycle Bin Feature'}).EnabledScopes.Count -gt 0
    if ($recycleBinEnabled) {
        Write-Log "  Corbeille AD activée"
    } else {
        Write-Log "  Corbeille AD NON activée" "WARN"
    }
    $recycleBin = [PSCustomObject]@{
        RecycleBinEnabled = $recycleBinEnabled
    }
    Export-ToCsv -Data $recycleBin -Name "16_Recycle_Bin_Status"
} catch { Write-Log "  Erreur Recycle Bin : $_" "ERROR" }

# ========================================================================
# 17. SCHÉMA AD
# ========================================================================
Write-Log "17. Version du schéma..."
try {
    $schemaVersion = Get-ADObject (Get-ADRootDSE).schemaNamingContext -Properties objectVersion |
        Select-Object @{N='SchemaVersion';E={$_.objectVersion}},
            @{N='SchemaVersionName';E={
                switch ($_.objectVersion) {
                    87  { "Windows Server 2016/2019/2022" }
                    88  { "Windows Server 2019" }
                    89  { "Windows Server 2022" }
                    90  { "Windows Server 2025" }
                    default { "Inconnu ($($_.objectVersion))" }
                }
            }},
            DistinguishedName
    Export-ToCsv -Data $schemaVersion -Name "17_Schema_Version"
} catch { Write-Log "  Erreur Schema : $_" "ERROR" }

# ========================================================================
# 18. NIVEAUX FONCTIONNELS
# ========================================================================
Write-Log "18. Niveaux fonctionnels..."
try {
    $funcLevels = [PSCustomObject]@{
        ForestFunctionalLevel  = $forest.ForestMode
        DomainFunctionalLevel  = $domain.DomainMode
    }
    Export-ToCsv -Data $funcLevels -Name "18_Functional_Levels"
} catch { Write-Log "  Erreur Functional Levels : $_" "ERROR" }

# ========================================================================
# 19. DNS AD-INTÉGRÉ (partitions d'application)
# ========================================================================
Write-Log "19. Partitions DNS AD-intégrées..."
try {
    $dnsPartitions = Get-ADObject -Filter {objectClass -eq 'dnsZone'} `
        -SearchBase "DC=DomainDnsZones,$($domain.DistinguishedName)" -Properties * |
        Select-Object Name, whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $dnsPartitions -Name "19_DNS_AD_Zones_Domain"
} catch { Write-Log "  Erreur DNS Domain Zones : $_" "ERROR" }

try {
    $dnsForestPartitions = Get-ADObject -Filter {objectClass -eq 'dnsZone'} `
        -SearchBase "DC=ForestDnsZones,$($forest.RootDomain.Replace('.',',DC=') -replace '^','DC=')" -Properties * |
        Select-Object Name, whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $dnsForestPartitions -Name "19_DNS_AD_Zones_Forest"
} catch { Write-Log "  Erreur DNS Forest Zones : $_" "ERROR" }

# ========================================================================
# 20. DÉLÉGATIONS (AdminSDHolder, AdminCount)
# ========================================================================
Write-Log "20. Objets avec AdminCount=1..."
try {
    $adminCountObjects = Get-ADObject -Filter {AdminCount -eq 1} -Properties AdminCount, objectClass,
        whenCreated, whenChanged |
        Select-Object Name, objectClass, AdminCount, whenCreated, whenChanged, DistinguishedName
    Export-ToCsv -Data $adminCountObjects -Name "20_AdminCount_Objects"
} catch { Write-Log "  Erreur AdminCount : $_" "ERROR" }

# ========================================================================
# 21. RÉSUMÉ GLOBAL
# ========================================================================
Write-Log "21. Résumé global..."
try {
    $summary = [PSCustomObject]@{
        AuditDate               = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        ForestName              = $forest.Name
        DomainName              = $domain.DNSRoot
        ForestMode              = $forest.ForestMode
        DomainMode              = $domain.DomainMode
        DomainControllerCount   = @($dcs).Count
        SiteCount               = @($sites).Count
        OUCount                 = @($ous).Count
        UserCount               = @($users).Count
        EnabledUserCount        = @($users | Where-Object { $_.Enabled -eq $true }).Count
        DisabledUserCount       = @($disabled).Count
        InactiveUserCount       = @($inactive).Count
        GroupCount              = @($groups).Count
        EmptyGroupCount         = @($emptyGroups).Count
        ComputerCount           = @($computers).Count
        InactiveComputerCount   = @($inactiveComputers).Count
        GPOCount                = if ($hasGPO) { @($gpos).Count } else { 'N/A' }
        TrustCount              = @($trusts).Count
        SPNAccountCount         = @($spnAccounts).Count
        RecycleBinEnabled       = $recycleBinEnabled
    }
    Export-ToCsv -Data $summary -Name "00_Summary"
} catch { Write-Log "  Erreur Summary : $_" "ERROR" }

# --- Fin ---
Write-Log "=========================================="
Write-Log "=== Audit Active Directory terminé ==="
Write-Log "Dossier d'export : $exportDir"
Write-Log "=========================================="

Write-Host "`nAudit terminé. Résultats dans : $exportDir" -ForegroundColor Green
