# ============================================================
# 02_Create-Scope.ps1
# Crée une étendue DHCP IPv4 avec exclusion, passerelle et
# options DNS/domaine. S'exécute LOCALEMENT sur le serveur DHCP.
# ============================================================

param(
    [string]$ScopeName      = "Plage test",
    [string]$NetworkId      = "10.31.2.0",
    [string]$SubnetMask     = "255.255.255.0",
    [string]$StartRange     = "10.31.2.100",
    [string]$EndRange       = "10.31.2.200",
    [string]$Gateway        = "10.31.2.1",
    [string]$ExclusionStart,
    [string]$ExclusionEnd,
    [string]$DomainName     = "g2-kahn.local",
    [string[]]$DnsServers   = @("10.31.2.11", "10.31.2.12"),
    [string]$State          = "Active"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Étendue DHCP '$ScopeName' ($NetworkId) ===" -ForegroundColor Cyan

# ── Idempotence : supprime l'étendue existante ────────────────
if (Get-DhcpServerv4Scope -ScopeId $NetworkId -ErrorAction SilentlyContinue) {
    Write-Host "  [WARN] L'étendue $NetworkId existe déjà — suppression." -ForegroundColor Yellow
    Remove-DhcpServerv4Scope -ScopeId $NetworkId -Force
}

# ── 1. Création (désactivée le temps de la config) ────────────
Add-DhcpServerv4Scope -Name $ScopeName -StartRange $StartRange -EndRange $EndRange `
                      -SubnetMask $SubnetMask -State InActive
Write-Host "  [OK] Étendue créée (InActive)." -ForegroundColor Green

# ── 2. Exclusion (optionnelle) ────────────────────────────────
if ($ExclusionStart -and $ExclusionEnd) {
    Add-DhcpServerv4ExclusionRange -ScopeId $NetworkId -StartRange $ExclusionStart -EndRange $ExclusionEnd
    Write-Host "  [OK] Exclusion $ExclusionStart -> $ExclusionEnd." -ForegroundColor Green
}

# ── 3. Options d'étendue : passerelle (003) ───────────────────
Set-DhcpServerv4OptionValue -ScopeId $NetworkId -Router $Gateway -DnsDomain $DomainName
Write-Host "  [OK] Passerelle (003) = $Gateway." -ForegroundColor Green

# ── 4. Options serveur : DNS (006) + domaine (015) ────────────
Set-DhcpServerv4OptionValue -DnsServer $DnsServers -DnsDomain $DomainName
Write-Host "  [OK] DNS (006) = $($DnsServers -join ', ') ; domaine (015) = $DomainName." -ForegroundColor Green

# ── 5. Activation finale ──────────────────────────────────────
Set-DhcpServerv4Scope -ScopeId $NetworkId -State $State
Write-Host "  [OK] Étendue passée en état '$State'." -ForegroundColor Green

Write-Host "`n--- Résultat ---" -ForegroundColor Cyan
Get-DhcpServerv4Scope | Select-Object ScopeId, Name, StartRange, EndRange, State | Format-Table -AutoSize
