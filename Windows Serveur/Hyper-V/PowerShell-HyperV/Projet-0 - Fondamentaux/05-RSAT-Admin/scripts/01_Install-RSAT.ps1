# ============================================================
# 01_Install-RSAT.ps1
# Installe les outils RSAT (Remote Server Administration Tools)
# sur un poste Windows 10/11. Idempotent.
# ============================================================

param(
    [string[]]$Capabilities = @(
        "Rsat.ActiveDirectory.DS-LDS.Tools",
        "Rsat.Dns.Tools",
        "Rsat.DHCP.Tools",
        "Rsat.GroupPolicy.Management.Tools",
        "Rsat.ServerManager.Tools"
    )
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Installation des outils RSAT ===" -ForegroundColor Cyan

foreach ($cap in $Capabilities) {
    # Get-WindowsCapability accepte un nom avec version ; on filtre par préfixe
    $state = Get-WindowsCapability -Online -Name "$cap*" -ErrorAction SilentlyContinue |
             Select-Object -First 1
    if ($state -and $state.State -eq "Installed") {
        Write-Host "  [SKIP] $cap déjà installé." -ForegroundColor Yellow
        continue
    }
    try {
        Add-WindowsCapability -Online -Name $state.Name | Out-Null
        Write-Host "  [OK] $cap installé." -ForegroundColor Green
    } catch {
        Write-Warning "  Échec pour $cap : $($_.Exception.Message)"
    }
}

Write-Host "`n--- État RSAT ---" -ForegroundColor Cyan
Get-WindowsCapability -Online -Name "Rsat*" |
    Where-Object { $_.State -eq "Installed" } |
    Select-Object Name, State | Format-Table -AutoSize
