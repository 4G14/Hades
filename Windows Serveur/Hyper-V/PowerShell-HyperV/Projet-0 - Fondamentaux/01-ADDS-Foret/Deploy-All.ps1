# ============================================================
# Deploy-All.ps1 — Orchestrateur — ADDS + Forêt
#
# Les scripts s'exécutent LOCALEMENT sur le contrôleur concerné.
# Cet orchestrateur sert de point d'entrée et passe les valeurs
# de Config.ps1 aux scripts selon l'étape choisie.
#
# Usage (sur G2-DC1) :
#   .\Deploy-All.ps1 -Step IPv4-DC1
#   .\Deploy-All.ps1 -Step Forest
#   .\Deploy-All.ps1 -Step Verify
#
# Usage (sur G2-DC2) :
#   .\Deploy-All.ps1 -Step IPv4-DC2
#   .\Deploy-All.ps1 -Step DC2
# ============================================================

param(
    [ValidateSet("IPv4-DC1","Forest","IPv4-DC2","DC2","Verify")]
    [string]$Step = "Verify"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

. "$PSScriptRoot\Config.ps1"
$scripts = "$PSScriptRoot\scripts"

Write-Host @"
╔══════════════════════════════════════════════╗
║   ADDS + Forêt — $($Config.DomainName)
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

switch ($Step) {
    "IPv4-DC1" {
        $dc = $Config.DC1
        & "$scripts\01_Set-IPv4.ps1" `
            -InterfaceAlias $dc.InterfaceAlias -IPAddress $dc.IPAddress `
            -PrefixLength $dc.PrefixLength -Gateway $dc.Gateway -DnsServers $dc.DnsServers
    }
    "Forest" {
        & "$scripts\02_Install-Forest-DC1.ps1" `
            -DomainName $Config.DomainName -DomainNetbiosName $Config.DomainNetbiosName `
            -ForestMode $Config.ForestMode -DomainMode $Config.DomainMode `
            -DatabasePath $Config.DatabasePath -LogPath $Config.LogPath -SysvolPath $Config.SysvolPath
    }
    "IPv4-DC2" {
        $dc = $Config.DC2
        & "$scripts\01_Set-IPv4.ps1" `
            -InterfaceAlias $dc.InterfaceAlias -IPAddress $dc.IPAddress `
            -PrefixLength $dc.PrefixLength -Gateway $dc.Gateway -DnsServers $dc.DnsServers
    }
    "DC2" {
        & "$scripts\03_Add-DC2.ps1" `
            -DomainName $Config.DomainName -PrimaryDcIp $Config.DC1.IPAddress `
            -InterfaceAlias $Config.DC2.InterfaceAlias `
            -DatabasePath $Config.DatabasePath -LogPath $Config.LogPath -SysvolPath $Config.SysvolPath
    }
    "Verify" {
        & "$scripts\04_Verify.ps1"
    }
}

Write-Host "`n[FIN] Étape '$Step' terminée." -ForegroundColor Green
