# ============================================================
# Deploy-All.ps1 — Orchestrateur — RSAT / Admin distante
#
# S'exécute LOCALEMENT sur le poste d'administration (Win10/11).
#
# Usage :
#   .\Deploy-All.ps1                 (RSAT + RemoteAdmin)
#   .\Deploy-All.ps1 -Step RSAT
#   .\Deploy-All.ps1 -Step RemoteAdmin
# ============================================================

param(
    [ValidateSet("All","RSAT","RemoteAdmin")]
    [string]$Step = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. "$PSScriptRoot\Config.ps1"
$scripts = "$PSScriptRoot\scripts"

Write-Host @"
╔══════════════════════════════════════════════╗
║   RSAT / Administration distante
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

function Invoke-Rsat        { & "$scripts\01_Install-RSAT.ps1" -Capabilities $Config.RsatCapabilities }
function Invoke-RemoteAdmin { & "$scripts\02_Enable-RemoteAdmin.ps1" -TrustedHosts $Config.TrustedHosts }

switch ($Step) {
    "RSAT"        { Invoke-Rsat }
    "RemoteAdmin" { Invoke-RemoteAdmin }
    "All" {
        Invoke-Rsat
        Invoke-RemoteAdmin
    }
}

Write-Host "`n[FIN] Étape '$Step' terminée." -ForegroundColor Green
