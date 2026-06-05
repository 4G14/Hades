# ============================================================
#  08_Verify-Infrastructure.ps1
#  Vérifie l'ensemble de l'infrastructure déployée.
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS
# ============================================================

param(
    [string]$DomainName    = "hygie31.local",
    [string]$DomainDN      = "DC=hygie31,DC=local",
    [string]$ParisDC       = "SRV-DC-PARIS",
    [string]$NantesDC      = "SRV-RODC-NANTES",
    [string]$ParisDCIP     = "10.10.1.10",
    [string]$NantesDCIP    = "10.10.2.10"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"
Import-Module ActiveDirectory

$passed = 0
$failed = 0
$warnings = 0

function Test-Check {
    param([string]$Name, [bool]$Result, [string]$Detail = "")
    if ($Result) {
        Write-Host "  [PASS] $Name $Detail" -ForegroundColor Green
        $script:passed++
    } else {
        Write-Host "  [FAIL] $Name $Detail" -ForegroundColor Red
        $script:failed++
    }
}

function Test-Warning {
    param([string]$Name, [string]$Detail = "")
    Write-Host "  [WARN] $Name $Detail" -ForegroundColor Yellow
    $script:warnings++
}

Write-Host "`n╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     VÉRIFICATION COMPLÈTE DE L'INFRASTRUCTURE              ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan

# ══════════════════════════════════════════════════════════════
#  1. Active Directory
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 1. Active Directory ──────────────────────────────────" -ForegroundColor Cyan

# Domaine
$domain = Get-ADDomain -ErrorAction SilentlyContinue
Test-Check "Domaine AD opérationnel" ($null -ne $domain) "($($domain.DNSRoot))"

# Forêt
$forest = Get-ADForest -ErrorAction SilentlyContinue
Test-Check "Forêt AD opérationnelle" ($null -ne $forest) "($($forest.Name))"

# Niveau fonctionnel
Test-Check "Niveau fonctionnel forêt" ($forest.ForestMode -ge "Windows2016Forest") "($($forest.ForestMode))"
Test-Check "Niveau fonctionnel domaine" ($domain.DomainMode -ge "Windows2016Domain") "($($domain.DomainMode))"

# ══════════════════════════════════════════════════════════════
#  2. Contrôleurs de domaine
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 2. Contrôleurs de domaine ────────────────────────────" -ForegroundColor Cyan

$dcs = Get-ADDomainController -Filter *
Test-Check "Nombre de DC >= 2" (($dcs | Measure-Object).Count -ge 2) "($(($dcs | Measure-Object).Count) DCs)"

# DC Paris
$parisDCObj = $dcs | Where-Object { $_.Name -eq $ParisDC }
Test-Check "DC Paris présent" ($null -ne $parisDCObj) "($ParisDC)"
if ($parisDCObj) {
    Test-Check "DC Paris — RWDC" (-not $parisDCObj.IsReadOnly) "(IsReadOnly=$($parisDCObj.IsReadOnly))"
    Test-Check "DC Paris — Site" ($parisDCObj.Site -eq "Paris") "(Site=$($parisDCObj.Site))"
}

# RODC Nantes
$nantesDCObj = $dcs | Where-Object { $_.Name -eq $NantesDC }
Test-Check "RODC Nantes présent" ($null -ne $nantesDCObj) "($NantesDC)"
if ($nantesDCObj) {
    Test-Check "RODC Nantes — Lecture seule" ($nantesDCObj.IsReadOnly) "(IsReadOnly=$($nantesDCObj.IsReadOnly))"
    Test-Check "RODC Nantes — Site" ($nantesDCObj.Site -eq "Nantes") "(Site=$($nantesDCObj.Site))"
}

# ══════════════════════════════════════════════════════════════
#  3. Sites et réplication
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 3. Sites et réplication ─────────────────────────────" -ForegroundColor Cyan

$sites = Get-ADReplicationSite -Filter *
Test-Check "Site 'Paris' existe" ($sites.Name -contains "Paris")
Test-Check "Site 'Nantes' existe" ($sites.Name -contains "Nantes")

$subnets = Get-ADReplicationSubnet -Filter *
Test-Check "Subnet Paris configuré" ($subnets.Name -contains "10.10.1.0/24")
Test-Check "Subnet Nantes configuré" ($subnets.Name -contains "10.10.2.0/24")

$siteLink = Get-ADReplicationSiteLink -Filter "Name -eq 'Paris-Nantes'" -ErrorAction SilentlyContinue
Test-Check "Lien inter-sites Paris-Nantes" ($null -ne $siteLink)

# Réplication
$replStatus = & repadmin /replsummary /errorsonly 2>&1
$replErrors = $replStatus | Where-Object { $_ -match "error|fail" }
Test-Check "Réplication sans erreurs" (($replErrors | Measure-Object).Count -eq 0) "(repadmin /replsummary)"

# ══════════════════════════════════════════════════════════════
#  4. Structure OU
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 4. Structure organisationnelle ──────────────────────" -ForegroundColor Cyan

$requiredOUs = @(
    "OU=Paris,$DomainDN"
    "OU=Nantes,$DomainDN"
    "OU=Utilisateurs,OU=Paris,$DomainDN"
    "OU=Utilisateurs,OU=Nantes,$DomainDN"
    "OU=Ordinateurs,OU=Paris,$DomainDN"
    "OU=Ordinateurs,OU=Nantes,$DomainDN"
    "OU=Groupes,OU=Paris,$DomainDN"
    "OU=Groupes,OU=Nantes,$DomainDN"
)

foreach ($ou in $requiredOUs) {
    $ouExists = Get-ADOrganizationalUnit -Identity $ou -ErrorAction SilentlyContinue
    Test-Check "OU $ou" ($null -ne $ouExists)
}

# ══════════════════════════════════════════════════════════════
#  5. Utilisateurs
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 5. Utilisateurs ─────────────────────────────────────" -ForegroundColor Cyan

$requiredUsers = @("paul.dupont", "marie.martin", "lucas.bernard", "sophie.leroy", "thomas.moreau", "ana.garcia", "julien.petit", "emma.roux")

foreach ($sam in $requiredUsers) {
    $user = Get-ADUser -Filter "SamAccountName -eq '$sam'" -Properties Enabled -ErrorAction SilentlyContinue
    Test-Check "Utilisateur $sam" ($null -ne $user -and $user.Enabled) "(Enabled=$($user.Enabled))"
}

# ══════════════════════════════════════════════════════════════
#  6. Groupes
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 6. Groupes ──────────────────────────────────────────" -ForegroundColor Cyan

$requiredGroups = @("GG-Direction", "GG-IT-Service", "GG-Commercial", "GG-RH", "GG-Comptabilite", "GG-Nantes-Users")

foreach ($grp in $requiredGroups) {
    $group = Get-ADGroup -Filter "Name -eq '$grp'" -ErrorAction SilentlyContinue
    $memberCount = if ($group) { (Get-ADGroupMember -Identity $grp | Measure-Object).Count } else { 0 }
    Test-Check "Groupe $grp" ($null -ne $group) "($memberCount membres)"
}

# Vérification IT
$itMembers = Get-ADGroupMember -Identity "GG-IT-Service" -ErrorAction SilentlyContinue | Select-Object -ExpandProperty SamAccountName
Test-Check "paul.dupont dans GG-IT-Service" ($itMembers -contains "paul.dupont")
Test-Check "julien.petit dans GG-IT-Service" ($itMembers -contains "julien.petit")

# ══════════════════════════════════════════════════════════════
#  7. GPO
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 7. Stratégies de groupe (GPO) ───────────────────────" -ForegroundColor Cyan

$requiredGPOs = @("GPO-Restriction-Horaires", "GPO-Blocage-USB", "GPO-Deploy-Flux")

foreach ($gpoName in $requiredGPOs) {
    $gpo = Get-GPO -Name $gpoName -ErrorAction SilentlyContinue
    Test-Check "GPO '$gpoName'" ($null -ne $gpo)
}

# Vérification des restrictions horaires
$testUser = Get-ADUser -Filter "SamAccountName -eq 'ana.garcia'" -Properties LogonHours -ErrorAction SilentlyContinue
if ($testUser -and $testUser.LogonHours) {
    Test-Check "Restriction horaires sur ana.garcia" ($true) "(LogonHours configuré)"
} else {
    Test-Warning "Restriction horaires sur ana.garcia" "(LogonHours non configuré)"
}

# ══════════════════════════════════════════════════════════════
#  8. Stockage
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 8. Stockage ─────────────────────────────────────────" -ForegroundColor Cyan

$volume = Get-Volume -DriveLetter D -ErrorAction SilentlyContinue
Test-Check "Lecteur D: présent" ($null -ne $volume) "($([math]::Round($volume.Size / 1GB, 2)) GB, $($volume.FileSystemLabel))"

$share = Get-SmbShare -Name "Software$" -ErrorAction SilentlyContinue
Test-Check "Partage Software$" ($null -ne $share) "($($share.Path))"

# ══════════════════════════════════════════════════════════════
#  9. Connectivité réseau
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 9. Connectivité réseau ──────────────────────────────" -ForegroundColor Cyan

$pingParis = Test-Connection -ComputerName $ParisDCIP -Count 1 -Quiet -ErrorAction SilentlyContinue
Test-Check "Connectivité DC Paris" $pingParis "($ParisDCIP)"

$pingNantes = Test-Connection -ComputerName $NantesDCIP -Count 1 -Quiet -ErrorAction SilentlyContinue
Test-Check "Connectivité RODC Nantes" $pingNantes "($NantesDCIP)"

# DNS
$dnsResolve = Resolve-DnsName -Name $DomainName -DnsOnly -ErrorAction SilentlyContinue
Test-Check "Résolution DNS $DomainName" ($null -ne $dnsResolve)

# ══════════════════════════════════════════════════════════════
#  10. RODC — Password Replication Policy
# ══════════════════════════════════════════════════════════════
Write-Host "`n── 10. RODC — Password Replication Policy ──────────────" -ForegroundColor Cyan

try {
    $prp = Get-ADDomainControllerPasswordReplicationPolicy -Identity $NantesDC -Allowed -ErrorAction SilentlyContinue
    $nantesAllowed = $prp | Where-Object { $_.SamAccountName -eq "GG-Nantes-Users" }
    Test-Check "GG-Nantes-Users dans Allowed List RODC" ($null -ne $nantesAllowed)
} catch {
    Test-Warning "Impossible de vérifier la PRP du RODC"
}

# ══════════════════════════════════════════════════════════════
#  Résumé final
# ══════════════════════════════════════════════════════════════
Write-Host "`n╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                     RÉSUMÉ DES TESTS                       ║" -ForegroundColor Cyan
Write-Host "╠══════════════════════════════════════════════════════════════╣" -ForegroundColor Cyan
Write-Host "║  Tests réussis   : $passed" -ForegroundColor Green
Write-Host "║  Tests échoués   : $failed" -ForegroundColor $(if ($failed -gt 0) { "Red" } else { "Green" })
Write-Host "║  Avertissements  : $warnings" -ForegroundColor $(if ($warnings -gt 0) { "Yellow" } else { "Green" })
Write-Host "║  Total           : $($passed + $failed + $warnings)" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan

if ($failed -eq 0) {
    Write-Host "`n  Infrastructure entièrement opérationnelle !" -ForegroundColor Green
} else {
    Write-Host "`n  $failed test(s) en échec — vérifiez les points ci-dessus." -ForegroundColor Red
}
