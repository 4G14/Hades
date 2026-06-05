---
tags:
  - windows
  - serveur
  - hyperV
  - limayrac
  - exercice
Date: 2026-03-09
cssclasses:
  - ff-eurostile
type: Scripting
---
Étudiants :
- Guillaume **Adsuar**
- Eric **Jalao**

Enseignant :
- Didier **Ayné**

## Brief **Brief**

L’objectif est d’écrire des commandes **PowerShell** :
- Promouvoir un Windows Server AD DS,
- créer une nouvelle forêt,
- ajouter un deuxième contrôleur de domaine pour renforcer la résilience du domaine.
## Rappels niveau schéma ADDS

![[Installer DC + Forêt 2026-03-09 18.56.43.excalidraw|2000]]

- **ForestMode** = niveau global de toute la forêt
- **DomainMode** = niveau d’un domaine dans la forêt

### Structure globale de la forêt et du domaine

![[Installer DC + Forêt 2026.excalidraw|2000]]

- `DomainName` → nom DNS du domaine
- `DomainNetbiosName` → nom court utilisé par certains protocoles
- `DatabasePath` : emplacement de la base AD
- `LogPath` : emplacement des journaux AD
- `SysvolPath` : partage SYSVOL (GPO, scripts)

## Scripts
### IPv4

```powershell
# Obtenir l'interface
Get-NetAdapter
# supprimer l'ancienne ip
Remove-NetIPAddress -InterfaceAlias "Ethernet" -AddressFamily IPv4 -Confirm:$false

New-NetIPAddress `
  -InterfaceAlias "Ethernet" `
  -IPAddress "192.168.1.50" `
  -PrefixLength 24 `
  -DefaultGateway "192.168.1.1"
  
  Set-DnsClientServerAddress `
  -InterfaceAlias "Ethernet" `
  -ServerAddresses ("8.8.8.8","8.8.4.4")
  
  Set-NetIPInterface -InterfaceAlias "Ethernet" -Dhcp Enabled

Set-DnsClientServerAddress `
  -InterfaceAlias "Ethernet" `
  -ResetServerAddresses

```

### G2-DC1
#### FOS DC

```powershell
	# =========================
	# Variables
	# =========================
	$FeatureName              = "AD-Domain-Services"
	$IncludeManagementTools   = $true
	
	# =========================
	# Installation du rôle
	# =========================
	Install-WindowsFeature $FeatureName -IncludeManagementTools:$IncludeManagementTools
	
	Restart-Computer -Force
```

---

[WAIT]

---

```powershell
# =========================
# Variables
# =========================
$DomainName               = "g2-kahn.local"
$DomainNetbiosName        = "G2-KAHN"
$DatabasePath             = "C:\Windows\NTDS"   # Base de données Active Directory (NTDS.dit)
$LogPath                  = "C:\Windows\NTDS"   # Logs transactionnels AD
$SysvolPath               = "C:\Windows\SYSVOL" # GPO + scripts de connexion
$DomainMode               = "WinThreshold"       # Windows Server 2016+
$ForestMode               = "WinThreshold" # Windows Server 2016+
$CreateDnsDelegation      = $false
$InstallDns               = $true
$NoRebootOnCompletion     = $false
$ForceInstall             = $true


# =========================
# Import du module AD DS
# =========================

Import-Module ADDSDeployment

# =========================
# Promotion du premier contrôleur de domaine
# =========================

Install-ADDSForest `
  -CreateDnsDelegation:$CreateDnsDelegation `
  -DatabasePath $DatabasePath `
  -DomainMode $DomainMode `
  -DomainName $DomainName `
  -DomainNetbiosName $DomainNetbiosName `
  -ForestMode $ForestMode `
  -InstallDns:$InstallDns `
  -LogPath $LogPath `
  -NoRebootOnCompletion:$NoRebootOnCompletion `
  -SysvolPath $SysvolPath `
  -Force:$ForceInstall
```

---
#### Déploiement d'une forêt
```mermaid
flowchart LR

A[Server Windows]

A --> B[Install AD DS]

B --> C[Create Forest]

C --> D[Domain g2-kahn.local]

D --> E[NetBIOS G2-KAHN]

D --> F[Domain Controller]

F --> G[NTDS Database]
F --> H[SYSVOL]
F --> I[DNS]

H --> J[GPO]
H --> K[Login scripts]
```

---
### G2-DC2

#### 1) Préparer le serveur, pointer le DNS vers G2-DC1 et joindre le domaine

```powershell
# =========================
# Variables
# =========================
$PrimaryDCIPAddress       = "10.31.2.11" # IP de G2-DC1
$InterfaceAlias           = "Ethernet"
$FeatureName              = "AD-Domain-Services"
$IncludeManagementTools   = $true
$DomainName               = "g2-kahn.local"

# =========================
# Configuration DNS
# =========================
Set-DnsClientServerAddress `
  -InterfaceAlias $InterfaceAlias `
  -ServerAddresses $PrimaryDCIPAddress

# =========================
# Installation du rôle AD DS
# =========================
Install-WindowsFeature $FeatureName -IncludeManagementTools:$IncludeManagementTools

# =========================
# Jonction au domaine
# =========================
$DomainCred = Get-Credential "G2-KAHN\Administrator"

Add-Computer `
  -DomainName $DomainName `
  -Credential $DomainCred `
  -Restart
```

i#### 2) Promouvoir G2-DC2 en contrôleur de domaine supplémentaire

```powershell
# =========================
# Variables
# =========================
$DomainName               = "g2-kahn.local"
$DatabasePath             = "C:\Windows\NTDS"
$LogPath                  = "C:\Windows\NTDS"
$SysvolPath               = "C:\Windows\SYSVOL"
$InstallDns               = $true
$NoRebootOnCompletion     = $false
$ForceInstall             = $true

$DomainCred = Get-Credential "G2-KAHN\Administrator"
$SafeModePassword = Read-Host "Mot de passe DSRM" -AsSecureString

# =========================
# Import du module AD DS
# =========================
Import-Module ADDSDeployment

# =========================
# Promotion du second contrôleur de domaine
# =========================
Install-ADDSDomainController `
  -DomainName $DomainName `
  -Credential $DomainCred `
  -SafeModeAdministratorPassword $SafeModePassword `
  -InstallDns:$InstallDns `
  -DatabasePath $DatabasePath `
  -LogPath $LogPath `
  -SysvolPath $SysvolPath `
  -NoRebootOnCompletion:$NoRebootOnCompletion `
  -Force:$ForceInstall
```

#### 3) Vérifications simples après promotion

```powershell
Get-ADDomainController -Filter * | Select-Object HostName, IPv4Address, IsGlobalCatalog
repadmin /replsummary
```


[[Créer un environnement virtuel python]]
## 

Copy-Item "\\ServeurSource\Deploy\monfichier.exe" -Destination "C:\Destination\" -Recurse