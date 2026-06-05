## Création du rôle DHCP
### Groupe1

```powershell
# Définition des variables 
$ServerFQDN = "$($env:COMPUTERNAME).$($env:USERDNSDOMAIN)" 
$ServerIP = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike "*Loopback*" }).IPAddress[0] 

Write-Host "Début de l'installation du rôle DHCP sur $ServerFQDN..." -ForegroundColor Cyan 

# 1. Installation du rôle DHCP et des outils de gestion 
try { 
    Install-WindowsFeature -Name DHCP -IncludeManagementTools -ErrorAction Stop 
    Write-Host "Le rôle DHCP a été installé avec succès." -ForegroundColor Green 
} 

catch { 
    Write-Warning "Erreur lors de l'installation du rôle : $($_.Exception.Message)" 
    exit 
} 

# 2. Création des groupes de sécurité DHCP 
Write-Host "Configuration des groupes de sécurité..." -ForegroundColor Cyan 
Add-DhcpServerSecurityGroup -ComputerName $ServerFQDN 

# 3. Redémarrage du service pour appliquer les changements 
Restart-Service DHCPServer -Force 

# 4. Autorisation du serveur dans l'Active Directory 
Write-Host "Autorisation du serveur dans le domaine (IP: $ServerIP)..." -ForegroundColor Cyan 

try { 
    Add-DhcpServerInDC -DnsName $ServerFQDN -IPAddress $ServerIP -ErrorAction Stop 
    Write-Host "Le serveur a été autorisé avec succès dans l'Active Directory." -ForegroundColor Green 
} 
catch { 
    Write-Warning "L'autorisation a échoué. Vérifiez que vous avez les droits Administrateur du Domaine." 
    Write-Warning "Détails : $($_.Exception.Message)" 
} 

Write-Host "Processus terminé." -ForegroundColor Cyan
```
### Groupe 2

```powershell
Install-WindowsFeature DHCP -IncludeManagementTools  
Add-DhcpServerInDC -DnsName G2-DC1.g2-kahn.local  
netsh dhcp add securitygroups  
Set-ItemProperty –Path registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\ServerManager\Roles\12 –Name ConfigurationState –Value 2
```
## Création d'une étendue DHCP Powershell

### Groupe1-etendudhcp
```powershell
# --- Définition des variables --- 
$ScopeName = "Branch Office" 
$ScopeId = "10.31.1.0" # L'identifiant de l'étendue correspond à l'adresse du réseau 
$StartIP = "10.31.1.100" 
$EndIP = "10.31.1.200" 
$SubnetMask = "255.255.255.0" 
$ExclusionStart = "10.31.1.195" 
$ExclusionEnd = "10.31.1.200" 
$Gateway = "10.31.1.1" xz
$DomainName = "g1-kahn.local" 
$DnsServers = "10.31.1.11", "10.31.1.12" 

# --- 1. Création de l'étendue --- 
# L'étendue est créée avec le paramètre -State InActive et conserve la durée de bail par défaut (8 jours) 

Write-Host "Création de l'étendue $ScopeName (Désactivée)..." -ForegroundColor Cyan 
Add-DhcpServerv4Scope -Name $ScopeName -StartRange $StartIP -EndRange $EndIP -SubnetMask $SubnetMask -State InActive 

# --- 2. Ajout de l'exclusion --- 

Write-Host "Ajout de la plage d'exclusion..." -ForegroundColor Cyan 
Add-DhcpServerv4ExclusionRange -ScopeId $ScopeId -StartRange $ExclusionStart -EndRange $ExclusionEnd 

# --- 3. Configuration des options de l'étendue --- 

Write-Host "Configuration de la passerelle et du nom de domaine sur l'étendue..." -ForegroundColor Cyan 
Set-DhcpServerv4OptionValue -ScopeId $ScopeId -Router $Gateway -DnsDomain $DomainName 

# --- 4. Configuration des Server Options (Globales) --- 

# En omettant le paramètre -ScopeId, les options s'appliquent au niveau du serveur 

Write-Host "Configuration des options 006 et 015 au niveau du serveur..." -ForegroundColor Cyan 
Set-DhcpServerv4OptionValue -DnsServer $DnsServers -DnsDomain $DomainName 

# --- 6. Activation de l'étendue --- 

Write-Host "Activation de l'étendue..." -ForegroundColor Cyan 
Set-DhcpServerv4Scope -ScopeId $ScopeId -State Active 
Write-Host "Configuration de l'étendue terminée." -ForegroundColor Green ```
```

### Groupe2
```powershell
$ScopeName   = "Plage test"  
$NetworkId   = "10.31.2.0"  
$SubnetMask  = "255.255.255.0"  
$StartRange  = "10.31.2.100"  
$EndRange    = "10.31.2.200"  
$Gateway     = "10.31.2.1"  
$DnsServers  = "10.31.2.11", "10.31.2.12"  
$DomainName  = "g2-kahn.local"  
  
if (Get-DhcpServerv4Scope -ScopeId $NetworkId -ErrorAction SilentlyContinue) {  
    Write-Host "L'étendue $NetworkId existe déjà. Suppression en cours..." -ForegroundColor Yellow  
    Remove-DhcpServerv4Scope -ScopeId $NetworkId -Force  
}  
  
Write-Host "Création de l'étendue : $ScopeName..." -ForegroundColor Cyan  
Add-DhcpServerv4Scope -Name $ScopeName   
                      -StartRange $StartRange   
                      -EndRange $EndRange   
                      -SubnetMask $SubnetMask   
                      -State Active  
  
Write-Host "Configuration des options DNS et Domaine au niveau Serveur..." -ForegroundColor Yellow  
Set-DhcpServerv4OptionValue -OptionId 6 -Value $DnsServers  
Set-DhcpServerv4OptionValue -OptionId 15 -Value $DomainName  
  
Write-Host "Configuration de la passerelle ($Gateway) pour l'étendue..." -ForegroundColor Cyan  
Set-DhcpServerv4OptionValue -ScopeId $NetworkId -OptionId 3 -Value $Gateway  
```

