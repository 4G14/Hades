# ============================================================
# 03_Live-Migration.ps1
# Active la migration dynamique sur l'hôte puis migre une VM
# à chaud vers un autre hôte Hyper-V.
# S'exécute LOCALEMENT sur l'hôte SOURCE.
# ============================================================

param(
    [string]$VMName          = "test-live-migration",
    [string]$DestinationHost = "192.168.100.2",
    [string]$DestinationPath = "C:\VMs\test-live-migration",
    [ValidateSet("Kerberos","CredSSP")]
    [string]$AuthType        = "Kerberos",
    [switch]$EnableOnly       # n'active que la migration, sans déplacer
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── 1. Activation de la Live Migration sur l'hôte ─────────────
Write-Host "`n=== Activation de la migration dynamique ===" -ForegroundColor Cyan
Enable-VMMigration
Set-VMHost -VirtualMachineMigrationAuthenticationType $AuthType
Set-VMHost -UseAnyNetworkForMigration $true
Write-Host "  [OK] Migration activée (authentification : $AuthType)." -ForegroundColor Green

if ($EnableOnly) {
    Write-Host "  [i] Mode -EnableOnly : aucun déplacement effectué." -ForegroundColor Yellow
    return
}

# ── 2. Migration de la VM ─────────────────────────────────────
Write-Host "`n=== Live Migration de '$VMName' -> $DestinationHost ===" -ForegroundColor Cyan
Move-VM -Name $VMName `
        -DestinationHost $DestinationHost `
        -DestinationStoragePath $DestinationPath

Write-Host "  [OK] VM '$VMName' migrée vers $DestinationHost." -ForegroundColor Green
Write-Host "  Vérifiez l'état sur l'hôte de destination (Get-VM)." -ForegroundColor Gray
