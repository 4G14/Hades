<#
.SYNOPSIS
    Audit complet de l'infrastructure DNS pour cartographie.
.DESCRIPTION
    Collecte toutes les zones DNS, enregistrements, forwarders, zones de stub,
    redirections conditionnelles, paramètres de récursion, cache, DNSSEC,
    statistiques et diagnostics. Exporte en CSV dans un dossier horodaté.
    Nécessite le module RSAT DnsServer.
.PARAMETER OutputPath
    Dossier racine de sortie.
.PARAMETER DnsServers
    Liste de serveurs DNS à auditer. Si omis, découverte via AD.
.EXAMPLE
    .\audit.dns.ps1
    .\audit.dns.ps1 -DnsServers "dns01.contoso.com","dns02.contoso.com"
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\Audit_DNS",
    [string[]]$DnsServers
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

# --- Vérification du module RSAT DnsServer ---
if (-not (Get-Module -ListAvailable -Name DnsServer)) {
    Write-Host "[ERREUR] Le module 'DnsServer' n'est pas installé." -ForegroundColor Red
    Write-Host "Ce module fait partie des RSAT (Remote Server Administration Tools)." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour l'installer (admin requis) :" -ForegroundColor Cyan
    Write-Host "  # Windows 10/11 :" -ForegroundColor Gray
    Write-Host '  Add-WindowsCapability -Online -Name Rsat.Dns.Tools~~~~0.0.1.0' -ForegroundColor White
    Write-Host "  # Windows Server :" -ForegroundColor Gray
    Write-Host '  Install-WindowsFeature -Name RSAT-DNS-Server' -ForegroundColor White
    return
}
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Import-Module DnsServer -ErrorAction Stop -SkipEditionCheck
} else {
    Import-Module DnsServer -ErrorAction Stop
}

# --- Initialisation ---
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$exportDir = Join-Path $OutputPath $timestamp
New-Item -ItemType Directory -Path $exportDir -Force | Out-Null
$logFile = Join-Path $exportDir "_audit_dns.log"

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

# --- Découverte des serveurs DNS ---
Write-Log "=== Audit DNS - Début ==="

if (-not $DnsServers) {
    Write-Log "Découverte automatique des serveurs DNS via AD..."
    try {
        $domain = [System.DirectoryServices.ActiveDirectory.Domain]::GetCurrentDomain()
        $DnsServers = $domain.DomainControllers | ForEach-Object { $_.Name }
        Write-Log "Serveurs DNS trouvés : $($DnsServers -join ', ')"
    }
    catch {
        Write-Log "Impossible de découvrir via AD : $_" "ERROR"
        try {
            $DnsServers = @($env:COMPUTERNAME)
            Write-Log "Utilisation du serveur local : $($DnsServers[0])"
        }
        catch {
            Write-Log "Impossible de déterminer un serveur DNS. Spécifiez -DnsServers" "ERROR"
            return
        }
    }
}

# --- Boucle sur chaque serveur DNS ---
foreach ($server in $DnsServers) {
    $srv = $server -replace '\..*$', ''
    Write-Log "=========================================="
    Write-Log "Audit du serveur DNS : $server"
    Write-Log "=========================================="

    # ---- 1. Paramètres globaux du serveur DNS ----
    Write-Log "1. Paramètres globaux..."
    try {
        $dnsServerSettings = Get-DnsServer -ComputerName $server -ErrorAction SilentlyContinue -WarningAction SilentlyContinue
        if ($dnsServerSettings) {
            $serverSettings = $dnsServerSettings.ServerSetting |
                Select-Object *, @{N='ServerName';E={$server}}
            Export-ToCsv -Data $serverSettings -Name "01_Server_Settings" -ServerName $srv
        }
    } catch { Write-Log "  Erreur Server Settings : $_" "ERROR" }

    # ---- 2. Paramètres de récursion ----
    Write-Log "2. Récursion..."
    try {
        $recursion = Get-DnsServerRecursion -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $recursion -Name "02_Recursion" -ServerName $srv
    } catch { Write-Log "  Erreur Recursion : $_" "ERROR" }

    # ---- 3. Forwarders ----
    Write-Log "3. Forwarders..."
    try {
        $forwarders = Get-DnsServerForwarder -ComputerName $server
        $fwdData = $forwarders.IPAddress | ForEach-Object {
            [PSCustomObject]@{
                IPAddress     = $_.ToString()
                ServerName    = $server
                UseRootHint   = $forwarders.UseRootHint
                Timeout       = $forwarders.Timeout
            }
        }
        Export-ToCsv -Data $fwdData -Name "03_Forwarders" -ServerName $srv
    } catch { Write-Log "  Erreur Forwarders : $_" "ERROR" }

    # ---- 4. Root Hints ----
    Write-Log "4. Root Hints..."
    try {
        $rootHints = Get-DnsServerRootHint -ComputerName $server |
            ForEach-Object {
                $rh = $_
                $rh.IPAddress | ForEach-Object {
                    [PSCustomObject]@{
                        NameServer  = $rh.NameServer.RecordData.NameServer
                        IPAddress   = $_.RecordData.IPv4Address.ToString()
                        ServerName  = $server
                    }
                }
            }
        Export-ToCsv -Data $rootHints -Name "04_Root_Hints" -ServerName $srv
    } catch { Write-Log "  Erreur Root Hints : $_" "ERROR" }

    # ---- 5. Paramètres de cache ----
    Write-Log "5. Cache..."
    try {
        $cache = Get-DnsServerCache -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $cache -Name "05_Cache_Settings" -ServerName $srv
    } catch { Write-Log "  Erreur Cache : $_" "ERROR" }

    # ---- 6. Paramètres de scavenging (nettoyage) globaux ----
    Write-Log "6. Scavenging global..."
    try {
        $scavenging = Get-DnsServerScavenging -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $scavenging -Name "06_Scavenging_Global" -ServerName $srv
    } catch { Write-Log "  Erreur Scavenging : $_" "ERROR" }

    # ---- 7. Diagnostics / Event Logging ----
    Write-Log "7. Diagnostics..."
    try {
        $diag = Get-DnsServerDiagnostics -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $diag -Name "07_Diagnostics" -ServerName $srv
    } catch { Write-Log "  Erreur Diagnostics : $_" "ERROR" }

    # ---- 8. Statistiques ----
    Write-Log "8. Statistiques..."
    try {
        $stats = Get-DnsServerStatistics -ComputerName $server
        # Extraire les sous-objets pertinents
        $queryStats = $stats.QueryStatistics | Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $queryStats -Name "08_Stats_Query" -ServerName $srv

        $recurStats = $stats.RecursionStatistics | Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $recurStats -Name "08_Stats_Recursion" -ServerName $srv

        $timeStats = $stats.TimeStatistics | Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $timeStats -Name "08_Stats_Time" -ServerName $srv
    } catch { Write-Log "  Erreur Stats : $_" "ERROR" }

    # ---- 9. Zones DNS ----
    Write-Log "9. Zones DNS..."
    $allZones = @()
    try {
        $zones = Get-DnsServerZone -ComputerName $server
        $allZones = $zones | Select-Object ZoneName, ZoneType, IsAutoCreated,
            IsDsIntegrated, IsReverseLookupZone, IsSigned, DynamicUpdate,
            ReplicationScope, DirectoryPartitionName, MasterServers,
            @{N='NotifyServers';E={$_.NotifyServers -join ','}},
            @{N='SecondaryServers';E={$_.SecondaryServers -join ','}},
            @{N='ServerName';E={$server}}
        Export-ToCsv -Data $allZones -Name "09_Zones" -ServerName $srv
        Write-Log "  Nombre de zones : $(@($zones).Count)"
    } catch {
        Write-Log "  Erreur Zones : $_" "ERROR"
        $zones = @()
    }

    # ---- 10. Redirections conditionnelles ----
    Write-Log "10. Redirections conditionnelles..."
    try {
        $conditionalFwd = $zones | Where-Object { $_.ZoneType -eq 'Forwarder' } |
            ForEach-Object {
                $z = $_
                [PSCustomObject]@{
                    ZoneName      = $z.ZoneName
                    MasterServers = ($z.MasterServers -join ',')
                    IsDsIntegrated = $z.IsDsIntegrated
                    ServerName    = $server
                }
            }
        Export-ToCsv -Data $conditionalFwd -Name "10_Conditional_Forwarders" -ServerName $srv
    } catch { Write-Log "  Erreur Conditional Forwarders : $_" "ERROR" }

    # ---- 11. Zones de stub ----
    Write-Log "11. Zones de stub..."
    try {
        $stubZones = $zones | Where-Object { $_.ZoneType -eq 'Stub' } |
            Select-Object ZoneName, MasterServers, IsDsIntegrated,
                @{N='ServerName';E={$server}}
        Export-ToCsv -Data $stubZones -Name "11_Stub_Zones" -ServerName $srv
    } catch { Write-Log "  Erreur Stub Zones : $_" "ERROR" }

    # ---- 12. Enregistrements par zone ----
    Write-Log "12. Enregistrements DNS par zone..."
    $allRecords = @()
    $primaryAndADZones = $zones | Where-Object {
        $_.ZoneType -in @('Primary','Integrated') -and -not $_.IsAutoCreated
    }

    foreach ($zone in $primaryAndADZones) {
        $zn = $zone.ZoneName
        Write-Log "  --- Zone : $zn ---"
        try {
            $records = Get-DnsServerResourceRecord -ComputerName $server -ZoneName $zn |
                Select-Object HostName, RecordType, Type, Timestamp,
                    @{N='TTL';E={$_.TimeToLive.ToString()}},
                    @{N='RecordData';E={$_.RecordData.ToString()}},
                    @{N='ZoneName';E={$zn}},
                    @{N='ServerName';E={$server}}
            $allRecords += $records
            Write-Log "    $(@($records).Count) enregistrements"
        } catch { Write-Log "    Erreur Records zone $zn : $_" "ERROR" }
    }
    Export-ToCsv -Data $allRecords -Name "12_All_Records" -ServerName $srv

    # Synthèse par type d'enregistrement
    if ($allRecords.Count -gt 0) {
        $recordSummary = $allRecords | Group-Object RecordType |
            Select-Object @{N='RecordType';E={$_.Name}},
                @{N='Count';E={$_.Count}},
                @{N='ServerName';E={$server}}
        Export-ToCsv -Data $recordSummary -Name "12_Records_Summary" -ServerName $srv
    }

    # ---- 13. Enregistrements spécifiques : A, AAAA, CNAME, MX, SRV, NS, PTR, TXT, SOA ----
    Write-Log "13. Extraction par type d'enregistrement..."
    $recordTypes = @('A','AAAA','CNAME','MX','SRV','NS','PTR','TXT','SOA')
    foreach ($rt in $recordTypes) {
        $filtered = $allRecords | Where-Object { $_.RecordType -eq $rt }
        if ($filtered) {
            Export-ToCsv -Data $filtered -Name "13_Records_$rt" -ServerName $srv
        }
    }

    # ---- 14. DNSSEC - Zones signées ----
    Write-Log "14. DNSSEC..."
    try {
        $signedZones = $zones | Where-Object { $_.IsSigned -eq $true }
        foreach ($sz in $signedZones) {
            try {
                $dnssec = Get-DnsServerDnsSecZoneSetting -ComputerName $server -ZoneName $sz.ZoneName |
                    Select-Object *, @{N='ServerName';E={$server}}
                Export-ToCsv -Data $dnssec -Name "14_DNSSEC_$($sz.ZoneName)" -ServerName $srv
            } catch { Write-Log "    Erreur DNSSEC zone $($sz.ZoneName) : $_" "ERROR" }

            try {
                $signingKeys = Get-DnsServerSigningKey -ComputerName $server -ZoneName $sz.ZoneName |
                    Select-Object *, @{N='ZoneName';E={$sz.ZoneName}}, @{N='ServerName';E={$server}}
                Export-ToCsv -Data $signingKeys -Name "14_DNSSEC_Keys_$($sz.ZoneName)" -ServerName $srv
            } catch { Write-Log "    Erreur DNSSEC Keys zone $($sz.ZoneName) : $_" "ERROR" }

            try {
                $trustAnchors = Get-DnsServerTrustAnchor -ComputerName $server -Name $sz.ZoneName |
                    Select-Object *, @{N='ServerName';E={$server}}
                Export-ToCsv -Data $trustAnchors -Name "14_DNSSEC_TrustAnchors_$($sz.ZoneName)" -ServerName $srv
            } catch { Write-Log "    Erreur DNSSEC Trust Anchors : $_" "ERROR" }
        }
    } catch { Write-Log "  Erreur DNSSEC : $_" "ERROR" }

    # ---- 15. Zone Aging (vieillissement par zone) ----
    Write-Log "15. Zone Aging..."
    $agingData = @()
    foreach ($zone in $primaryAndADZones) {
        try {
            $aging = Get-DnsServerZoneAging -ComputerName $server -Name $zone.ZoneName |
                Select-Object ZoneName, AgingEnabled, NoRefreshInterval, RefreshInterval,
                    ScavengeServers, @{N='ServerName';E={$server}}
            $agingData += $aging
        } catch { Write-Log "    Erreur Aging zone $($zone.ZoneName) : $_" "ERROR" }
    }
    Export-ToCsv -Data $agingData -Name "15_Zone_Aging" -ServerName $srv

    # ---- 16. Zone Transfers (AXFR/IXFR) ----
    Write-Log "16. Zone Transfers..."
    $transferData = @()
    foreach ($zone in $primaryAndADZones) {
        try {
            $zt = Get-DnsServerZone -ComputerName $server -Name $zone.ZoneName |
                Select-Object ZoneName,
                    @{N='SecureSecondaries';E={$_.SecureSecondaries}},
                    @{N='SecondaryServers';E={$_.SecondaryServers -join ','}},
                    @{N='NotifyServers';E={$_.NotifyServers -join ','}},
                    @{N='Notify';E={$_.Notify}},
                    @{N='ServerName';E={$server}}
            $transferData += $zt
        } catch { Write-Log "    Erreur ZoneTransfer $($zone.ZoneName) : $_" "ERROR" }
    }
    Export-ToCsv -Data $transferData -Name "16_Zone_Transfers" -ServerName $srv

    # ---- 17. Enregistrements obsolètes (stale records) ----
    Write-Log "17. Enregistrements obsolètes..."
    try {
        $staleThreshold = (Get-Date).AddDays(-90)
        $staleRecords = $allRecords | Where-Object {
            $_.Timestamp -and $_.Timestamp -is [datetime] -and $_.Timestamp -lt $staleThreshold
        }
        Export-ToCsv -Data $staleRecords -Name "17_Stale_Records" -ServerName $srv
        if ($staleRecords) {
            Write-Log "  Enregistrements obsolètes (>90j) : $(@($staleRecords).Count)"
        }
    } catch { Write-Log "  Erreur Stale Records : $_" "ERROR" }

    # ---- 18. Enregistrements en doublon ----
    Write-Log "18. Doublons potentiels..."
    try {
        $duplicates = $allRecords |
            Where-Object { $_.RecordType -in @('A','AAAA','CNAME') } |
            Group-Object HostName, ZoneName |
            Where-Object { $_.Count -gt 1 } |
            ForEach-Object {
                $_.Group | Select-Object HostName, RecordType, RecordData, ZoneName,
                    @{N='DuplicateCount';E={$_.Count}}, @{N='ServerName';E={$server}}
            }
        Export-ToCsv -Data $duplicates -Name "18_Duplicates" -ServerName $srv
    } catch { Write-Log "  Erreur Duplicates : $_" "ERROR" }

    # ---- 19. Analyse reverse DNS (PTR) ----
    Write-Log "19. Couverture reverse DNS..."
    try {
        $reverseZones = $zones | Where-Object { $_.IsReverseLookupZone -eq $true }
        $reverseInfo = $reverseZones | Select-Object ZoneName, ZoneType, IsDsIntegrated,
            @{N='ServerName';E={$server}}
        Export-ToCsv -Data $reverseInfo -Name "19_Reverse_Zones" -ServerName $srv
    } catch { Write-Log "  Erreur Reverse Zones : $_" "ERROR" }

    # ---- 20. Query Resolution Policies ----
    Write-Log "20. Query Resolution Policies..."
    try {
        $qrPolicies = Get-DnsServerQueryResolutionPolicy -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $qrPolicies -Name "20_Query_Resolution_Policies" -ServerName $srv
    } catch { Write-Log "  Erreur QR Policies : $_" "ERROR" }

    # ---- 21. Client Subnets ----
    Write-Log "21. Client Subnets..."
    try {
        $clientSubnets = Get-DnsServerClientSubnet -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $clientSubnets -Name "21_Client_Subnets" -ServerName $srv
    } catch { Write-Log "  Erreur Client Subnets : $_" "ERROR" }

    # ---- 22. Zone Scopes ----
    Write-Log "22. Zone Scopes..."
    foreach ($zone in $primaryAndADZones) {
        # Ignorer TrustAnchors et les zones reverse qui ne supportent pas les scopes
        if ($zone.ZoneName -eq 'TrustAnchors' -or $zone.IsReverseLookupZone) { continue }
        try {
            $zoneScopes = Get-DnsServerZoneScope -ComputerName $server -ZoneName $zone.ZoneName -ErrorAction Stop |
                Select-Object ZoneName, @{N='ScopeName';E={$_.ZoneScope}},
                    @{N='ServerName';E={$server}}
            if ($zoneScopes -and @($zoneScopes).Count -gt 1) {
                Export-ToCsv -Data $zoneScopes -Name "22_ZoneScopes_$($zone.ZoneName)" -ServerName $srv
            }
        } catch { Write-Log "    Erreur ZoneScopes $($zone.ZoneName) : $_" "ERROR" }
    }

    # ---- 23. Response Rate Limiting ----
    Write-Log "23. Response Rate Limiting (RRL)..."
    try {
        $rrl = Get-DnsServerResponseRateLimiting -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $rrl -Name "23_RRL" -ServerName $srv
    } catch { Write-Log "  Erreur RRL : $_" "ERROR" }

    # ---- 24. Global Query Block List ----
    Write-Log "24. Global Query Block List..."
    try {
        $gqbl = Get-DnsServerGlobalQueryBlockList -ComputerName $server |
            Select-Object *, @{N='ServerName';E={$server}}
        Export-ToCsv -Data $gqbl -Name "24_Global_Query_Block_List" -ServerName $srv
    } catch { Write-Log "  Erreur GQBL : $_" "ERROR" }

    Write-Log "Audit du serveur $server terminé."
}

# --- Résumé ---
Write-Log "=========================================="
Write-Log "=== Audit DNS terminé ==="
Write-Log "Dossier d'export : $exportDir"
Write-Log "=========================================="

Write-Host "`nAudit terminé. Résultats dans : $exportDir" -ForegroundColor Green
