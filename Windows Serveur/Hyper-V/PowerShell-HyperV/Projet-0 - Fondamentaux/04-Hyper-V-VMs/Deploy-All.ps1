# ============================================================
# Deploy-All.ps1 — Orchestrateur — Hyper-V / VMs
#
# S'exécute LOCALEMENT sur l'hôte Hyper-V.
#
# Usage :
#   .\Deploy-All.ps1 -Step Switches
#   .\Deploy-All.ps1 -Step VMs
#   .\Deploy-All.ps1 -Step Clone
#   .\Deploy-All.ps1 -Step Migrate
#   .\Deploy-All.ps1 -Step All        (Switches + VMs)
# ============================================================

param(
    [ValidateSet("All","Switches","VMs","Clone","Migrate")]
    [string]$Step = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. "$PSScriptRoot\Config.ps1"
$scripts = "$PSScriptRoot\scripts"

Write-Host @"
╔══════════════════════════════════════════════╗
║   Hyper-V — Provisionnement de VMs
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

function Invoke-Switches { & "$scripts\01_Create-Switches.ps1" -Switches $Config.Switches }
function Invoke-VMs      { & "$scripts\02_Create-VMs.ps1" -CsvPath $Config.CsvPath -IsoPath $Config.IsoPath }

switch ($Step) {
    "Switches" { Invoke-Switches }
    "VMs"      { Invoke-VMs }
    "Clone" {
        & "$scripts\02b_Clone-VM.ps1" `
            -SourceVM $Config.Clone.SourceVM -NewVM $Config.Clone.NewVM -HyperVRoot $Config.HyperVRoot
    }
    "Migrate" {
        $m = $Config.Migration
        & "$scripts\03_Live-Migration.ps1" `
            -VMName $m.VMName -DestinationHost $m.DestinationHost `
            -DestinationPath $m.DestinationPath -AuthType $m.AuthType
    }
    "All" {
        Invoke-Switches
        Invoke-VMs
    }
}

Write-Host "`n[FIN] Étape '$Step' terminée." -ForegroundColor Green
