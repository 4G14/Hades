<#
.SYNOPSIS
    Audit complet de l'infrastructure DHCP pour cartographie.
.DESCRIPTION
    Collecte l'ensemble des informations DHCP : serveurs, scopes, réservations,
    baux actifs, options, failover, classes, filtres MAC, statistiques.
    Exporte le tout en CSV dans un dossier horodaté.
    Nécessite le module RSAT DhcpServer.
.PARAMETER OutputPath
    Dossier racine de sortie. Un sous-dossier horodaté sera créé.
.PARAMETER DhcpServers
    Liste de serveurs DHCP à auditer. Si omis, découverte automatique via AD.
.EXAMPLE
    .\audit.dhcp.ps1
    .\audit.dhcp.ps1 -DhcpServers "dhcp01.contoso.com","dhcp02.contoso.com"
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\Audit_DHCP",
    [string[]]$DhcpServers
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

# --- Vérification du module RSAT DhcpServer ---
if (-not (Get-Module -ListAvailable -Name DhcpServer)) {
    Write-Host "[ERREUR] Le module 'DhcpServer' n'est pas installé." -ForegroundColor Red
    Write-Host "Ce module fait partie des RSAT (Remote Server Administration Tools)." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour l'installer (admin requis) :" -ForegroundColor Cyan
    Write-Host "  # Windows 10/11 :" -ForegroundColor Gray
    Write-Host '  Add-WindowsCapability -Online -Name Rsat.DHCP.Tools~~~~0.0.1.0' -ForegroundColor White
    Write-Host "  # Windows Server :" -ForegroundColor Gray
    Write-Host '  Install-WindowsFeature -Name RSAT-DHCP' -ForegroundColor White
    return
}
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Import-Module DhcpServer -ErrorAction Stop -SkipEditionCheck
} else {
    Import-Module DhcpServer -ErrorAction Stop
}

# --- Initialisation du dossier de sortie ---
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$exportDir = Join-Path $OutputPath $timestamp
New-Item -ItemType Directory -Path $exportDir -Force | Out-Null
$logFile = Join-Path $exportDir "_audit_dhcp.log"

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $entry = "[{0}] [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    $entry | Tee-Object -FilePath $logFile -Append
}

function Export-ToCsv {
    param($Data, [string]$Name, [string]$ServerName = "")
    if ($null -eq $Data -or @($Data).Count -eq 0) {
        Write-Log "  Aucune donnée pour $Name" "WARN"
        return
    }
    $prefix = if ($ServerName) { "${ServerName}_" } else { "" }
    $file = Join-Path $exportDir "${prefix}${Name}.csv"
    $Data | Export-Csv -Path $file -NoTypeInformation -Encoding UTF8 -Delimiter ";"
    Write-Log "  Exporté : $file ($(@($Data).Count) lignes)"
}

# --- Découverte des serveurs DHCP ---
Write-Log "=== Audit DHCP - Début ==="

if (-not $DhcpServers) {
    Write-Log "Découverte automatique des serveurs DHCP autorisés dans AD..."
    try {
        $authorized = Get-DhcpServerInDC
        $DhcpServers = $authorized | Select-Object -ExpandProperty DnsName
        Export-ToCsv -Data $authorized -Name "00_Serveurs_DHCP_Autorises"
        Write-Log "Serveurs DHCP autorisés trouvés : $($DhcpServers -join ', ')"
    }
    catch {
        Write-Log "Impossible de découvrir les serveurs DHCP via AD : $_" "ERROR"
        Write-Log "Spécifiez les serveurs avec -DhcpServers" "ERROR"
        return
    }
}

# --- Boucle sur chaque serveur DHCP ---
foreach ($server in $DhcpServers) {
    $srv = $server -replace '\..*$', ''  # Nom court pour les fichiers
    Write-Log "=========================================="
    Write-Log "Audit du serveur DHCP : $server"
    Write-Log "=========================================="

    # ---- 1. Informations générales du serveur ----
    Write-Log "1. Informations du serveur..."
    try {
        $serverInfo = Get-DhcpServerSetting -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $serverInfo -Name "01_Server_Settings" -ServerName $srv
    } catch { Write-Log "  Erreur Server Settings : $_" "ERROR" }

    try {
        $serverVersion = Get-DhcpServerVersion -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $serverVersion -Name "01_Server_Version" -ServerName $srv
    } catch { Write-Log "  Erreur Server Version : $_" "ERROR" }

    # ---- 2. Database ----
    Write-Log "2. Base de données DHCP..."
    try {
        $dbInfo = Get-DhcpServerDatabase -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $dbInfo -Name "02_Database" -ServerName $srv
    } catch { Write-Log "  Erreur Database : $_" "ERROR" }

    # ---- 3. Audit log configuration ----
    Write-Log "3. Configuration audit log..."
    try {
        $auditLog = Get-DhcpServerAuditLog -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $auditLog -Name "03_AuditLog_Config" -ServerName $srv
    } catch { Write-Log "  Erreur AuditLog : $_" "ERROR" }

    # ---- 4. Options globales (Server-level) ----
    Write-Log "4. Options globales du serveur..."
    try {
        $serverOptions = Get-DhcpServerv4OptionValue -ComputerName $server -All |
            Select-Object OptionId, Name,
                @{N='Value';E={($_.Value -join ', ')}},
                Type, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $serverOptions -Name "04_Options_Globales" -ServerName $srv
    } catch { Write-Log "  Erreur Options Globales : $_" "ERROR" }

    # ---- 5. Classes d'options (Vendor & User) ----
    Write-Log "5. Classes d'options..."
    try {
        $vendorClasses = Get-DhcpServerv4Class -ComputerName $server -Type Vendor |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $vendorClasses -Name "05_Vendor_Classes" -ServerName $srv
    } catch { Write-Log "  Erreur Vendor Classes : $_" "ERROR" }

    try {
        $userClasses = Get-DhcpServerv4Class -ComputerName $server -Type User |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $userClasses -Name "05_User_Classes" -ServerName $srv
    } catch { Write-Log "  Erreur User Classes : $_" "ERROR" }

    # ---- 6. Définitions d'options personnalisées ----
    Write-Log "6. Définitions d'options..."
    try {
        $optionDefs = Get-DhcpServerv4OptionDefinition -ComputerName $server |
            Select-Object OptionId, Name, Description, Type, DefaultValue, VendorClass,
                @{N='ServerName';E={$server}}
        Export-ToCsv -Data $optionDefs -Name "06_Option_Definitions" -ServerName $srv
    } catch { Write-Log "  Erreur Option Definitions : $_" "ERROR" }

    # ---- 7. Politiques (Server-level) ----
    Write-Log "7. Politiques serveur..."
    try {
        $serverPolicies = Get-DhcpServerv4Policy -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $serverPolicies -Name "07_Policies_Server" -ServerName $srv
    } catch { Write-Log "  Erreur Policies Server : $_" "ERROR" }

    # ---- 8. Filtres MAC (Allow / Deny) ----
    Write-Log "8. Filtres MAC..."
    try {
        $macFilterAllow = Get-DhcpServerv4Filter -ComputerName $server -List Allow |
            Select-Object MacAddress, Description, @{N='FilterType';E={'Allow'}},
                @{N='ServerName';E={$server}}
        Export-ToCsv -Data $macFilterAllow -Name "08_MAC_Filter_Allow" -ServerName $srv
    } catch { Write-Log "  Erreur MAC Allow : $_" "ERROR" }

    try {
        $macFilterDeny = Get-DhcpServerv4Filter -ComputerName $server -List Deny |
            Select-Object MacAddress, Description, @{N='FilterType';E={'Deny'}},
                @{N='ServerName';E={$server}}
        Export-ToCsv -Data $macFilterDeny -Name "08_MAC_Filter_Deny" -ServerName $srv
    } catch { Write-Log "  Erreur MAC Deny : $_" "ERROR" }

    # ---- 9. Failover relationships ----
    Write-Log "9. Relations de failover..."
    try {
        $failover = Get-DhcpServerv4Failover -ComputerName $server |
            Select-Object Name, PartnerServer, Mode, State, ScopeId,
                MaxClientLeadTime, StateSwitchInterval, LoadBalancePercent,
                ServerRole, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $failover -Name "09_Failover" -ServerName $srv
    } catch { Write-Log "  Erreur Failover : $_" "ERROR" }

    # ---- 10. Scopes IPv4 ----
    Write-Log "10. Scopes IPv4..."
    $allScopes = @()
    try {
        $scopes = Get-DhcpServerv4Scope -ComputerName $server
        $allScopes = $scopes | Select-Object ScopeId, Name, SubnetMask, StartRange,
            EndRange, State, LeaseDuration, Description,
            @{N='ServerName';E={$server}}
        Export-ToCsv -Data $allScopes -Name "10_Scopes_IPv4" -ServerName $srv
        Write-Log "  Nombre de scopes : $(@($scopes).Count)"
    } catch {
        Write-Log "  Erreur Scopes : $_" "ERROR"
        $scopes = @()
    }

    # ---- 11. Statistiques par scope ----
    Write-Log "11. Statistiques globales IPv4..."
    try {
        $statsGlobal = Get-DhcpServerv4Statistics -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $statsGlobal -Name "11_Stats_Globales" -ServerName $srv
    } catch { Write-Log "  Erreur Stats Globales : $_" "ERROR" }

    $allScopeStats   = @()
    $allLeases        = @()
    $allReservations  = @()
    $allExclusions    = @()
    $allScopeOptions  = @()
    $allScopePolicies = @()

    foreach ($scope in $scopes) {
        $sid = $scope.ScopeId.ToString()
        Write-Log "  --- Scope : $sid ($($scope.Name)) ---"

        # Statistiques du scope
        try {
            $scopeStats = Get-DhcpServerv4ScopeStatistics -ComputerName $server -ScopeId $sid |
                Select-Object *, @{N='ScopeName';E={$scope.Name}}, @{N='ServerName';E={$server}}
            $allScopeStats += $scopeStats
        } catch { Write-Log "    Erreur Stats scope $sid : $_" "ERROR" }

        # Baux actifs
        try {
            $leases = Get-DhcpServerv4Lease -ComputerName $server -ScopeId $sid |
                Select-Object IPAddress, ScopeId, ClientId, HostName, AddressState,
                    LeaseExpiryTime, @{N='ScopeName';E={$scope.Name}},
                    @{N='ServerName';E={$server}}
            $allLeases += $leases
        } catch { Write-Log "    Erreur Leases scope $sid : $_" "ERROR" }

        # Réservations
        try {
            $reservations = Get-DhcpServerv4Reservation -ComputerName $server -ScopeId $sid |
                Select-Object IPAddress, ScopeId, ClientId, Name, Description, Type,
                    @{N='ScopeName';E={$scope.Name}}, @{N='ServerName';E={$server}}
            $allReservations += $reservations
        } catch { Write-Log "    Erreur Reservations scope $sid : $_" "ERROR" }

        # Plages d'exclusion
        try {
            $exclusions = Get-DhcpServerv4ExclusionRange -ComputerName $server -ScopeId $sid |
                Select-Object ScopeId, StartRange, EndRange,
                    @{N='ScopeName';E={$scope.Name}}, @{N='ServerName';E={$server}}
            $allExclusions += $exclusions
        } catch { Write-Log "    Erreur Exclusions scope $sid : $_" "ERROR" }

        # Options du scope
        try {
            $scopeOpts = Get-DhcpServerv4OptionValue -ComputerName $server -ScopeId $sid -All |
                Select-Object OptionId, Name,
                    @{N='Value';E={($_.Value -join ', ')}},
                    Type,
                    @{N='ScopeId';E={$sid}}, @{N='ScopeName';E={$scope.Name}},
                    @{N='ServerName';E={$server}}
            $allScopeOptions += $scopeOpts
        } catch { Write-Log "    Erreur Options scope $sid : $_" "ERROR" }

        # Politiques du scope
        try {
            $scopePols = Get-DhcpServerv4Policy -ComputerName $server -ScopeId $sid |
                Select-Object *, @{N='ScopeName';E={$scope.Name}}, @{N='ServerName';E={$server}}
            $allScopePolicies += $scopePols
        } catch { Write-Log "    Erreur Policies scope $sid : $_" "ERROR" }
    }

    Export-ToCsv -Data $allScopeStats   -Name "12_Scope_Statistics"  -ServerName $srv
    Export-ToCsv -Data $allLeases        -Name "13_Leases_Actifs"     -ServerName $srv
    Export-ToCsv -Data $allReservations  -Name "14_Reservations"      -ServerName $srv
    Export-ToCsv -Data $allExclusions    -Name "15_Exclusions"        -ServerName $srv
    Export-ToCsv -Data $allScopeOptions  -Name "16_Scope_Options"     -ServerName $srv
    Export-ToCsv -Data $allScopePolicies -Name "17_Scope_Policies"    -ServerName $srv

    # ---- 12. Superscopes ----
    Write-Log "12. Superscopes..."
    try {
        $superscopes = Get-DhcpServerv4Superscope -ComputerName $server |
            Select-Object SuperscopeName, ScopeId, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $superscopes -Name "18_Superscopes" -ServerName $srv
    } catch { Write-Log "  Erreur Superscopes : $_" "ERROR" }

    # ---- 13. Scopes & baux IPv6 (si présents) ----
    Write-Log "13. Scopes IPv6..."
    try {
        $scopesV6 = Get-DhcpServerv6Scope -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $scopesV6 -Name "19_Scopes_IPv6" -ServerName $srv

        $allLeasesV6 = @()
        foreach ($s6 in $scopesV6) {
            try {
                $l6 = Get-DhcpServerv6Lease -ComputerName $server -Prefix $s6.Prefix |
                    Select-Object *, @{N='ServerName';E={$server}}
                $allLeasesV6 += $l6
            } catch { Write-Log "    Erreur Leases IPv6 $($s6.Prefix) : $_" "ERROR" }
        }
        Export-ToCsv -Data $allLeasesV6 -Name "20_Leases_IPv6" -ServerName $srv
    } catch { Write-Log "  Erreur Scopes IPv6 : $_" "ERROR" }

    # ---- 14. DNS Dynamic Update settings ----
    Write-Log "14. Paramètres DNS Dynamic Update..."
    try {
        $dnsSettings = Get-DhcpServerv4DnsSetting -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $dnsSettings -Name "21_DNS_Dynamic_Update" -ServerName $srv
    } catch { Write-Log "  Erreur DNS Settings : $_" "ERROR" }

    # ---- 15. Credentials pour DNS Update ----
    Write-Log "15. DNS Credentials..."
    try {
        $dnsCred = Get-DhcpServerDnsCredential -ComputerName $server |
            Select-Object UserName, DomainName, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $dnsCred -Name "22_DNS_Credentials" -ServerName $srv
    } catch { Write-Log "  Erreur DNS Credentials : $_" "ERROR" }

    Write-Log "Audit du serveur $server terminé."
}

# --- Résumé final ---
Write-Log "=========================================="
Write-Log "=== Audit DHCP terminé ==="
Write-Log "Dossier d'export : $exportDir"
Write-Log "=========================================="

Write-Host "`nAudit terminé. Résultats dans : $exportDir" -ForegroundColor Green
