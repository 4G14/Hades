# ============================================================
# Deploy-All.ps1 — Orchestrateur — NPS / RADIUS / VPN
#
# Les rôles se répartissent sur deux serveurs :
#   - NPS/RADIUS  -> serveur NPS (ex : G2-DC1)
#   - RRAS/VPN    -> routeur RTR
# Chaque étape se lance LOCALEMENT sur le serveur concerné.
#
# Usage (sur le NPS) :
#   .\Deploy-All.ps1 -Step NPS
#   .\Deploy-All.ps1 -Step RadiusClient
#
# Usage (sur le RTR) :
#   .\Deploy-All.ps1 -Step RRAS
#   .\Deploy-All.ps1 -Step L2TP
# ============================================================

param(
    [ValidateSet("NPS","RadiusClient","RRAS","L2TP")]
    [string]$Step
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. "$PSScriptRoot\Config.ps1"
$scripts = "$PSScriptRoot\scripts"

Write-Host @"
╔══════════════════════════════════════════════╗
║   NPS / RADIUS / VPN — $($Config.DomainName)
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

if (-not $Step) {
    Write-Host "Précisez -Step : NPS | RadiusClient (sur le NPS) ; RRAS | L2TP (sur le RTR)." -ForegroundColor Yellow
    return
}

switch ($Step) {
    "NPS"  { & "$scripts\01_Install-NPS.ps1" }
    "RadiusClient" {
        & "$scripts\02_Add-RadiusClient.ps1" `
            -ClientName $Config.Rtr.Name -ClientIp $Config.Rtr.LanIp -SharedSecret $Config.SharedSecret
    }
    "RRAS" { & "$scripts\03_Install-RRAS.ps1" }
    "L2TP" {
        & "$scripts\04_Migrate-L2TP.ps1" `
            -PresharedKey $Config.L2tpPresharedKey -FirewallPorts $Config.L2tpFirewallPorts
    }
}

Write-Host "`n[FIN] Étape '$Step' terminée." -ForegroundColor Green
