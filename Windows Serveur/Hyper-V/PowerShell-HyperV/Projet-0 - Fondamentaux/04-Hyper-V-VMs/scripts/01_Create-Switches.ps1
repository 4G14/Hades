# ============================================================
# 01_Create-Switches.ps1
# Crée les switches virtuels Hyper-V (idempotent).
# S'exécute LOCALEMENT sur l'hôte Hyper-V.
# ============================================================

param(
    [object[]]$Switches = @(
        @{ Name = "SWITCH-VM-LAN"; Type = "Private" },
        @{ Name = "SWITCH-VM-WAN"; Type = "External"; NIC = "LAN-VM" }
    )
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function New-SwitchIfAbsent {
    param([string]$Name, [string]$Type, [string]$NIC = "")

    if (Get-VMSwitch -Name $Name -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] '$Name' existe déjà." -ForegroundColor Yellow
        return
    }
    switch ($Type) {
        "Private"  { New-VMSwitch -Name $Name -SwitchType Private | Out-Null }
        "Internal" { New-VMSwitch -Name $Name -SwitchType Internal | Out-Null }
        "External" { New-VMSwitch -Name $Name -NetAdapterName $NIC -AllowManagementOS $false | Out-Null }
    }
    Write-Host "  [OK] Switch '$Name' ($Type) créé." -ForegroundColor Green
}

Write-Host "`n=== Création des switches virtuels ===" -ForegroundColor Cyan
foreach ($sw in $Switches) {
    $nic = if ($sw.ContainsKey("NIC")) { $sw.NIC } else { "" }
    New-SwitchIfAbsent -Name $sw.Name -Type $sw.Type -NIC $nic
}

Write-Host "`n--- Résultat ---" -ForegroundColor Cyan
Get-VMSwitch | Select-Object Name, SwitchType | Format-Table -AutoSize
