---
tags:
  - proG
  - MS
cssclasses:
cover: "[[hades.draw.excalidraw.svg]]"
---
# Documentation

[[docs Windows server|Cours Windows Server]]

# Fichiers

![[Dynamics-folder-content.base]]

## DHCP
### Installation et activation DHCP

```powershell
Install-WindowsFeature DHCP -IncludeManagementTools 
Add-DhcpServerInDC -DnsName G2-DC1.g2-kahn.local 
netsh dhcp add securitygroups 
Set-ItemProperty –Path registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ServerManager\Roles\12 –Name ConfigurationState –Value 2
```

```powershell
# --- Configuration des variables ---
$ScopeName   = "Plage test"
$NetworkId   = "10.31.2.0"
$SubnetMask  = "255.255.255.0"
$StartRange  = "10.31.2.100"
$EndRange    = "10.31.2.200"
$Gateway     = "10.31.2.1"
$DnsServers  = "10.31.2.11", "10.31.2.12"
$DomainName  = "g2-kahn.local"

# Nettoyage si l'étendue existe déjà
if (Get-DhcpServerv4Scope -ScopeId $NetworkId -ErrorAction SilentlyContinue) {
    Write-Host "L'étendue $NetworkId existe déjà. Suppression en cours..." -ForegroundColor Yellow
    Remove-DhcpServerv4Scope -ScopeId $NetworkId -Force
}

# Création de l'étendue
Write-Host "Création de l'étendue : $ScopeName..." -ForegroundColor Cyan
Add-DhcpServerv4Scope -Name $ScopeName 
                      -StartRange $StartRange 
                      -EndRange $EndRange 
                      -SubnetMask $SubnetMask 
                      -State Active

# Configuration des Options du SERVEUR (Globales)
Write-Host "Configuration des options DNS et Domaine au niveau Serveur..." -ForegroundColor Yellow
Set-DhcpServerv4OptionValue -OptionId 6 -Value $DnsServers
Set-DhcpServerv4OptionValue -OptionId 15 -Value $DomainName

# Configuration de la PASSERELLE (Spécifique à l'étendue)
Write-Host "Configuration de la passerelle ($Gateway) pour l'étendue..." -ForegroundColor Cyan
Set-DhcpServerv4OptionValue -ScopeId $NetworkId -OptionId 3 -Value $Gateway

Write-Host "Terminé ! Tout est configuré proprement." -ForegroundColor Green```
```

### Création d'un étendue

> C'est quoi les critères de VLAN ?.

```powershell
# --- Configuration des variables ---
$ScopeName = "Plage test"
$NetworkId = "10.31.2.0"
$SubnetMask = "255.255.255.0"
$StartRange = "10.31.2.100"
$EndRange = "10.31.2.200"
$Gateway = "10.31.2.1"

# Paramètres globaux (Serveur)
$DnsServers = "192.168.10.5", "8.8.8.8"
$DomainName = "mon-entreprise.local"

# 1. Création de l'étendue
Write-Host "Création de l'étendue : $ScopeName..." -ForegroundColor Cyan
Add-DhcpServerv4Scope -Name $ScopeName `
                      -StartRange $StartRange `
                      -EndRange $EndRange `
                      -SubnetMask $SubnetMask `
                      -State Active

# 2. Configuration des Options du SERVEUR (Globales)
# Note : L'absence du paramètre -ScopeId cible automatiquement le niveau serveur
Write-Host "Configuration des options globales du serveur (DNS et Nom de domaine)..." -ForegroundColor Yellow
Set-DhcpServerv4OptionValue -OptionId 6 -Value $DnsServers    # DNS
Set-DhcpServerv4OptionValue -OptionId 15 -Value $DomainName   # Nom de domaine

# 3. Configuration de l'Option de l'ÉTENDUE (Spécifique)
Write-Host "Configuration de la passerelle pour l'étendue $NetworkId..." -ForegroundColor Cyan
Set-DhcpServerv4OptionValue -ScopeId $NetworkId -OptionId 3 -Value $Gateway

Write-Host "Configuration terminée avec succès !" -ForegroundColor Green
```
## Planning
