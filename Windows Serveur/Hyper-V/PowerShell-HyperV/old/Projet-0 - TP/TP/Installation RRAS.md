```powershell

$ErrorActionPreference = "Stop"

Write-Host "=== Vérification du système ===" -ForegroundColor Cyan

$os = Get-CimInstance Win32_OperatingSystem
Write-Host "OS détecté : $($os.Caption)" -ForegroundColor Green

Write-Host "=== Installation des rôles et outils ===" -ForegroundColor Cyan

# Installe :
# - Remote Access
# - DirectAccess and VPN (RAS)
# - Routing
# - outils d'administration
$features = @(
    "RemoteAccess",
    "DirectAccess-VPN",
    "Routing",
    "RSAT-RemoteAccess-PowerShell"
)

$result = Install-WindowsFeature -Name $features -IncludeManagementTools

if (-not $result.Success) {
    throw "L'installation des rôles RRAS a échoué."
}

Write-Host "Rôles installés avec succès." -ForegroundColor Green

Write-Host "=== Activation du service RRAS ===" -ForegroundColor Cyan

Set-Service -Name RemoteAccess -StartupType Automatic
Start-Service -Name RemoteAccess

Write-Host "Service RemoteAccess démarré." -ForegroundColor Green

Write-Host "=== Informations réseau ===" -ForegroundColor Cyan
Get-NetAdapter | Select-Object Name, Status, MacAddress, LinkSpeed | Format-Table -AutoSize

Write-Host ""
Write-Host "=== Étape suivante obligatoire ===" -ForegroundColor Yellow
Write-Host "Ouvre la console 'Routing and Remote Access' (rrasmgmt.msc)" -ForegroundColor Yellow
Write-Host "Puis lance : 'Configure and Enable Routing and Remote Access'" -ForegroundColor Yellow
Write-Host ""
Write-Host "Pour un routeur/VPN classique, choisis ensuite selon ton besoin :" -ForegroundColor Yellow
Write-Host " - VPN access"
Write-Host " - NAT"
Write-Host " - LAN routing"
Write-Host ""
Write-Host "Installation terminée." -ForegroundColor Green
```

- [ ] Deploy VPN only
