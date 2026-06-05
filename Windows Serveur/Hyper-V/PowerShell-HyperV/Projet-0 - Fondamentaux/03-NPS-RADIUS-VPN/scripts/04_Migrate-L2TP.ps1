# ============================================================
# 04_Migrate-L2TP.ps1
# Migre le VPN de PPTP vers L2TP/IPsec :
#   - configure la clé pré-partagée (PSK) IPsec
#   - ouvre les ports UDP 500 / 4500 / 1701
# S'exécute LOCALEMENT sur le routeur VPN (RTR), en administrateur.
# ============================================================

param(
    [string]$PresharedKey = 'Pa$$w0rd',
    [object[]]$FirewallPorts = @(
        @{ DisplayName = "L2TP UDP 1701";        Port = 1701 },
        @{ DisplayName = "IPsec IKE UDP 500";    Port = 500  },
        @{ DisplayName = "IPsec NAT-T UDP 4500"; Port = 4500 }
    )
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── 1. Clé pré-partagée L2TP/IPsec ────────────────────────────
Write-Host "`n=== Configuration de la PSK L2TP/IPsec ===" -ForegroundColor Cyan
New-ItemProperty `
    -Path "HKLM:\SYSTEM\CurrentControlSet\Services\RemoteAccess\Parameters" `
    -Name "PSK" -PropertyType String -Value $PresharedKey -Force | Out-Null
Write-Host "  [OK] Clé L2TP/IPsec configurée." -ForegroundColor Green

# ── 2. Règles pare-feu ────────────────────────────────────────
Write-Host "`n=== Ouverture des ports VPN ===" -ForegroundColor Cyan
foreach ($rule in $FirewallPorts) {
    if (Get-NetFirewallRule -DisplayName $rule.DisplayName -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] Règle '$($rule.DisplayName)' déjà présente." -ForegroundColor Yellow
    } else {
        New-NetFirewallRule -DisplayName $rule.DisplayName -Direction Inbound `
                            -Protocol UDP -LocalPort $rule.Port -Action Allow | Out-Null
        Write-Host "  [OK] Règle '$($rule.DisplayName)' créée." -ForegroundColor Green
    }
}

# ── 3. Redémarrage RRAS ───────────────────────────────────────
Restart-Service RemoteAccess
Write-Host "`n  [OK] Service RRAS redémarré. L2TP/IPsec actif." -ForegroundColor Green

Write-Host "`n[i] Désactivez PPTP dans rrasmgmt.msc une fois L2TP validé." -ForegroundColor Cyan
