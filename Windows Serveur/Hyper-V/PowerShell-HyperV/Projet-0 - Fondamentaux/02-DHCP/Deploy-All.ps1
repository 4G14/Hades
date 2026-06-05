# ============================================================
# Deploy-All.ps1 — Orchestrateur — DHCP
#
# S'exécute LOCALEMENT sur le serveur DHCP (joint au domaine).
#
# Usage :
#   .\Deploy-All.ps1                 (Install + Scope + Verify)
#   .\Deploy-All.ps1 -Step Install
#   .\Deploy-All.ps1 -Step Scope
#   .\Deploy-All.ps1 -Step Verify
# ============================================================

param(
    [ValidateSet("All","Install","Scope","Verify")]
    [string]$Step = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. "$PSScriptRoot\Config.ps1"
$scripts = "$PSScriptRoot\scripts"

Write-Host @"
╔══════════════════════════════════════════════╗
║   DHCP — $($Config.DomainName)
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

function Invoke-Install {
    & "$scripts\01_Install-DHCP.ps1"
}

function Invoke-Scope {
    $s = $Config.Scope
    & "$scripts\02_Create-Scope.ps1" `
        -ScopeName $s.Name -NetworkId $s.NetworkId -SubnetMask $s.SubnetMask `
        -StartRange $s.StartRange -EndRange $s.EndRange -Gateway $s.Gateway `
        -ExclusionStart $s.ExclusionStart -ExclusionEnd $s.ExclusionEnd `
        -DomainName $Config.DomainName -DnsServers $Config.DnsServers -State $s.State
}

switch ($Step) {
    "Install" { Invoke-Install }
    "Scope"   { Invoke-Scope }
    "Verify"  { & "$scripts\03_Verify.ps1" }
    "All"     {
        Invoke-Install
        Invoke-Scope
        & "$scripts\03_Verify.ps1"
    }
}

Write-Host "`n[FIN] Étape '$Step' terminée." -ForegroundColor Green
