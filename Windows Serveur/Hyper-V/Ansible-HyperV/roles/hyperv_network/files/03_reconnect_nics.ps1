# ============================================================
# Script 3 — Reconnexion des cartes réseau vers SWITCH-LAN-VM2
# Groupe 2 — TP Evaluation AYNE
# ============================================================

param(
    [string[]]$VMNames      = @("G2-CL1", "G2-DC1", "G2-DC2"),
    [string]  $TargetSwitch = "SWITCH-LAN-VM2"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Reconnexion des NIC vers $TargetSwitch ===" -ForegroundColor Cyan

# Vérification que le switch cible existe
if (-not (Get-VMSwitch -Name $TargetSwitch -ErrorAction SilentlyContinue)) {
    throw "Switch '$TargetSwitch' introuvable. Exécuter d'abord le Script 1."
}

foreach ($vmName in $VMNames) {

    Write-Host "`n  VM : $vmName" -ForegroundColor White

    $vm = Get-VM -Name $vmName -ErrorAction SilentlyContinue
    if (-not $vm) {
        Write-Host "    [WARN] VM '$vmName' introuvable, ignorée." -ForegroundColor DarkYellow
        continue
    }

    $nics = Get-VMNetworkAdapter -VMName $vmName
    if (-not $nics) {
        Write-Host "    [WARN] Aucune carte réseau sur '$vmName'." -ForegroundColor DarkYellow
        continue
    }

    # Reconnecter la première carte réseau
    $primaryNic = $nics | Select-Object -First 1

    if ($primaryNic.SwitchName -eq $TargetSwitch) {
        Write-Host "    [SKIP] Déjà connectée à $TargetSwitch." -ForegroundColor Yellow
    } else {
        $oldSwitch = if ($primaryNic.SwitchName) { $primaryNic.SwitchName } else { "(non connectée)" }
        Connect-VMNetworkAdapter -VMNetworkAdapter $primaryNic -SwitchName $TargetSwitch
        Write-Host "    [OK] $($primaryNic.Name) : '$oldSwitch' → '$TargetSwitch'" -ForegroundColor Green
    }
}

Write-Host "`n=== Vérification finale ===" -ForegroundColor Cyan
foreach ($vmName in $VMNames) {
    if (Get-VM -Name $vmName -ErrorAction SilentlyContinue) {
        Get-VMNetworkAdapter -VMName $vmName |
            Select-Object @{N="VM";E={$_.VMName}}, Name, SwitchName, MacAddress |
            Format-Table -AutoSize
    }
}
