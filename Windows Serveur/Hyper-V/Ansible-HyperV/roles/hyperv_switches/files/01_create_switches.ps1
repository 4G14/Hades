# ============================================================
# Script 1 — Création des switches virtuels Hyper-V
# Groupe 2 — TP Evaluation AYNE
# ============================================================

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function New-HyperVSwitch {
    param(
        [string]$Name,
        [string]$Type,
        [string]$NicName = $null
    )

    $existing = Get-VMSwitch -Name $Name -ErrorAction SilentlyContinue
    if ($existing) {
        Write-Host "  [SKIP] Switch '$Name' existe déjà (Type: $($existing.SwitchType))" -ForegroundColor Yellow
        return
    }

    switch ($Type) {
        "Private" {
            New-VMSwitch -Name $Name -SwitchType Private | Out-Null
        }
        "External" {
            if (-not $NicName) { throw "NicName requis pour un switch External." }
            New-VMSwitch -Name $Name -SwitchType External -NetAdapterName $NicName -AllowManagementOS $false | Out-Null
        }
        "Internal" {
            New-VMSwitch -Name $Name -SwitchType Internal | Out-Null
        }
        default { throw "Type de switch inconnu : $Type" }
    }

    Write-Host "  [OK] Switch '$Name' ($Type) créé." -ForegroundColor Green
}

# ----------------------------------------------------------
Write-Host "`n=== Création des switches virtuels ===" -ForegroundColor Cyan

New-HyperVSwitch -Name "SWITCH-LAN-VM2" -Type "Private"
New-HyperVSwitch -Name "SWITCH-WAN"     -Type "External" -NicName "LAN-VM"

# ----------------------------------------------------------
Write-Host "`n=== Résultat ===" -ForegroundColor Cyan
Get-VMSwitch | Select-Object Name, SwitchType, NetAdapterInterfaceDescription |
    Format-Table -AutoSize
