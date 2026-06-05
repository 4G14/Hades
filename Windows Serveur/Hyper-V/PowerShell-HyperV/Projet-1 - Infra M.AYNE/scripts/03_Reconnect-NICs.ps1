# ============================================================
# 03_Reconnect-NICs.ps1
# S'exécute LOCALEMENT sur HYPERV1 (via Invoke-Command)
# ============================================================

param(
    [string[]]$VMNames      = @("G2-CL1", "G2-DC1", "G2-DC2"),
    [string]  $TargetSwitch = "SWITCH-LAN-VM2"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== Reconnexion des NIC vers '$TargetSwitch' ===" -ForegroundColor Cyan

if (-not (Get-VMSwitch -Name $TargetSwitch -ErrorAction SilentlyContinue)) {
    throw "Switch '$TargetSwitch' introuvable. Exécuter d'abord le script 01."
}

foreach ($vmName in $VMNames) {
    Write-Host "`n  VM : $vmName" -ForegroundColor White

    $vm = Get-VM -Name $vmName -ErrorAction SilentlyContinue
    if (-not $vm) { Write-Warning "  VM '$vmName' introuvable, ignorée."; continue }

    $nic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    if (-not $nic) { Write-Warning "  Aucune NIC sur '$vmName'."; continue }

    if ($nic.SwitchName -eq $TargetSwitch) {
        Write-Host "  [SKIP] Déjà connectée à '$TargetSwitch'." -ForegroundColor Yellow
    } else {
        $ancien = if ($nic.SwitchName) { $nic.SwitchName } else { "(non connectée)" }
        Connect-VMNetworkAdapter -VMNetworkAdapter $nic -SwitchName $TargetSwitch
        Write-Host "  [OK] '$ancien' → '$TargetSwitch'" -ForegroundColor Green
    }
}

Write-Host "`n--- Vérification ---" -ForegroundColor Cyan
foreach ($vmName in $VMNames) {
    if (Get-VM -Name $vmName -ErrorAction SilentlyContinue) {
        Get-VMNetworkAdapter -VMName $vmName |
            Select-Object @{N="VM";E={$_.VMName}}, Name, SwitchName |
            Format-Table -AutoSize
    }
}
