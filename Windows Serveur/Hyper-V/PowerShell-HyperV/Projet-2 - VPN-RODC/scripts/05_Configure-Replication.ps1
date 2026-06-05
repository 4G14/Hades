# ============================================================
#  05_Configure-Replication.ps1
#  Configure et vérifie la réplication AD entre Paris et Nantes.
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS (après promotion RODC)
# ============================================================

param(
    [string]$DomainName  = "hygie31.local",
    [string]$ParisDC     = "SRV-DC-PARIS",
    [string]$NantesDC    = "SRV-RODC-NANTES",
    [string]$SiteLinkName = "Paris-Nantes"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

Write-Host "`n=== ÉTAPE 5 : Configuration et vérification de la réplication ===" -ForegroundColor Cyan

# ── 5.1 Vérification des contrôleurs de domaine ──────────────
Write-Host "`n[5.1] Liste des contrôleurs de domaine du domaine $DomainName..." -ForegroundColor Yellow

$dcs = Get-ADDomainController -Filter * | Select-Object Name, Site, IsReadOnly, IsGlobalCatalog, IPv4Address, OperatingSystem
$dcs | Format-Table -AutoSize

if (($dcs | Measure-Object).Count -lt 2) {
    Write-Host "  ATTENTION : Moins de 2 DCs détectés. Le RODC de Nantes est-il promu ?" -ForegroundColor Red
    exit 1
}

# ── 5.2 Vérification du lien inter-sites ─────────────────────
Write-Host "[5.2] Vérification du lien inter-sites '$SiteLinkName'..." -ForegroundColor Yellow

$link = Get-ADReplicationSiteLink -Filter "Name -eq '$SiteLinkName'" -ErrorAction SilentlyContinue
if ($link) {
    Write-Host "  Lien          : $($link.Name)" -ForegroundColor Green
    Write-Host "  Sites         : $($link.SitesIncluded -join ', ')" -ForegroundColor Green
    Write-Host "  Coût          : $($link.Cost)" -ForegroundColor Green
    Write-Host "  Fréquence     : $($link.ReplicationFrequencyInMinutes) min" -ForegroundColor Green
} else {
    Write-Host "  ERREUR : Lien inter-sites '$SiteLinkName' introuvable." -ForegroundColor Red
    Write-Host "  Exécutez d'abord 03_Create-AD-Structure.ps1." -ForegroundColor Red
    exit 1
}

# ── 5.3 Forcer la réplication ─────────────────────────────────
Write-Host "`n[5.3] Déclenchement d'une réplication immédiate..." -ForegroundColor Yellow

try {
    # Réplication depuis Paris vers toutes les partitions
    $partitions = @(
        "DC=hygie31,DC=local"
        "CN=Configuration,DC=hygie31,DC=local"
        "CN=Schema,CN=Configuration,DC=hygie31,DC=local"
        "DC=DomainDnsZones,DC=hygie31,DC=local"
        "DC=ForestDnsZones,DC=hygie31,DC=local"
    )

    foreach ($partition in $partitions) {
        try {
            Sync-ADObject -Object $partition -Source "$ParisDC.$DomainName" -Destination "$NantesDC.$DomainName" -ErrorAction SilentlyContinue
        } catch {
            # Utiliser repadmin en fallback
        }
    }

    # Forcer via repadmin (plus fiable)
    Write-Host "  Exécution de repadmin /syncall..." -ForegroundColor Yellow
    $result = & repadmin /syncall /AdeP 2>&1
    $result | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }

    Write-Host "  Réplication déclenchée — OK" -ForegroundColor Green
} catch {
    Write-Host "  ATTENTION : $($_.Exception.Message)" -ForegroundColor Yellow
}

# ── 5.4 Vérification de l'état de la réplication ─────────────
Write-Host "`n[5.4] État de la réplication AD..." -ForegroundColor Yellow

# repadmin /replsummary
Write-Host "  --- Résumé de la réplication (repadmin /replsummary) ---" -ForegroundColor Cyan
$replSummary = & repadmin /replsummary 2>&1
$replSummary | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }

# repadmin /showrepl
Write-Host "`n  --- Détails de réplication (repadmin /showrepl) ---" -ForegroundColor Cyan
$replDetails = & repadmin /showrepl 2>&1
$replDetails | Select-Object -First 30 | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }

# ── 5.5 Test de réplication fonctionnelle ─────────────────────
Write-Host "`n[5.5] Test de réplication fonctionnelle..." -ForegroundColor Yellow

$testOUName = "TEST-Replication-$(Get-Date -Format 'yyyyMMddHHmmss')"
$testOUPath = "DC=hygie31,DC=local"

try {
    # Création d'une OU de test sur Paris
    New-ADOrganizationalUnit -Name $testOUName -Path $testOUPath -ProtectedFromAccidentalDeletion $false
    Write-Host "  OU de test '$testOUName' créée sur $ParisDC" -ForegroundColor Green

    # Forcer la réplication
    & repadmin /syncall /AdeP 2>&1 | Out-Null

    # Attendre un peu et vérifier sur le RODC
    Start-Sleep -Seconds 10

    $rodcSession = New-PSSession -ComputerName "$NantesDC.$DomainName" -ErrorAction SilentlyContinue
    if ($rodcSession) {
        $found = Invoke-Command -Session $rodcSession -ScriptBlock {
            param($ouName, $path)
            Get-ADOrganizationalUnit -Filter "Name -eq '$ouName'" -SearchBase $path -ErrorAction SilentlyContinue
        } -ArgumentList $testOUName, $testOUPath

        if ($found) {
            Write-Host "  OU de test répliquée sur $NantesDC — RÉPLICATION OK" -ForegroundColor Green
        } else {
            Write-Host "  OU non encore répliquée (la réplication peut prendre quelques minutes)" -ForegroundColor Yellow
        }

        Remove-PSSession $rodcSession
    } else {
        Write-Host "  INFO : Impossible d'ouvrir une session PS vers le RODC pour vérification." -ForegroundColor Yellow
    }

    # Nettoyage
    Remove-ADOrganizationalUnit -Identity "OU=$testOUName,$testOUPath" -Recursive -Confirm:$false
    Write-Host "  OU de test supprimée" -ForegroundColor Green

} catch {
    Write-Host "  ATTENTION : Test de réplication échoué : $($_.Exception.Message)" -ForegroundColor Yellow
    # Nettoyage en cas d'erreur
    Remove-ADOrganizationalUnit -Identity "OU=$testOUName,$testOUPath" -Recursive -Confirm:$false -ErrorAction SilentlyContinue
}

# ── 5.6 Vérification RODC ────────────────────────────────────
Write-Host "`n[5.6] Vérification spécifique du RODC..." -ForegroundColor Yellow

$rodc = Get-ADDomainController -Filter "Name -eq '$NantesDC'" -ErrorAction SilentlyContinue
if ($rodc) {
    Write-Host "  Nom         : $($rodc.Name)" -ForegroundColor Cyan
    Write-Host "  Site        : $($rodc.Site)" -ForegroundColor Cyan
    Write-Host "  RODC        : $($rodc.IsReadOnly)" -ForegroundColor Cyan
    Write-Host "  GC          : $($rodc.IsGlobalCatalog)" -ForegroundColor Cyan
    Write-Host "  IP          : $($rodc.IPv4Address)" -ForegroundColor Cyan

    if ($rodc.IsReadOnly) {
        Write-Host "  Le RODC fonctionne correctement en lecture seule." -ForegroundColor Green
    } else {
        Write-Host "  ATTENTION : Ce DC n'est PAS en mode RODC !" -ForegroundColor Red
    }
} else {
    Write-Host "  INFO : Le RODC '$NantesDC' n'est pas encore visible dans l'AD." -ForegroundColor Yellow
}

Write-Host "`n=== Fin de l'étape 5 ===" -ForegroundColor Cyan
