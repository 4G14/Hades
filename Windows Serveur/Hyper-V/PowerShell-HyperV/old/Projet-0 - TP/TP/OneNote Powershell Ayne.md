
# 19/02/2026

## Installation des serveurs Hyper-V

```

```
## Clonage VM
### Groupe 1

```powershell
$SourceVM = "G3-DC1" 
$NewVM    = "G3-DC2" 
$VHDPath  = "C:\HYPERV\$NewVM\Virtual Hard Drives\$NewVM.vhdx" 
$Path     = "C:\HYPERV" 
$IsoPath  = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso" 
$Config = Get-VM -Name $SourceVM 
$Net    = Get-VMNetworkAdapter -VMName $SourceVM | Select-Object -First 1 
$null = New-VM -Name $NewVM -MemoryStartupBytes $Config.MemoryStartup -Generation $Config.Generation -Path $Path -NewVHDPath $VHDPath -NewVHDSizeBytes 40GB 

Add-VMDvdDrive -VMName $NewVM -Path $IsoPath 

Set-VMProcessor -VMName $NewVM -Count $Config.ProcessorCount 
Connect-VMNetworkAdapter -VMName $NewVM -SwitchName $Net.SwitchName 

Get-VMIntegrationService -VMName $SourceVM | ForEach-Object { 
    if ($_.Enabled) { Enable-VMIntegrationService -VMName $NewVM -Name $_.Name } 
    else { Disable-VMIntegrationService -VMName $NewVM -Name $_.Name } 
} 

Set-VM -Name $NewVM -CheckpointType $Config.CheckpointType -SnapshotFileLocation $Config.SnapshotFileLocation -AutomaticStartAction $Config.AutomaticStartAction -AutomaticStartDelay $Config.AutomaticStartDelay -AutomaticStopAction $Config.AutomaticStopAction 

if ($Config.DynamicMemoryEnabled) { 
    Set-VMMemory -VMName $NewVM -DynamicMemoryEnabled $true -MinimumBytes $Config.MemoryMinimum -MaximumBytes $Config.MemoryMaximum 

} 
```

### Groupe 2

```powershell
$src = "G2-DC1" 
$new = "G2-DC2" 
$destinationPath = "C:\HYPERV\$new" 
$sourceVHDPath = (Get-VMHardDiskDrive -VMName $src).Path 
$newVHDPath = "$destinationPath\$new.vhdx" 
$source = Get-VM -Name $src 

if (!(Test-Path $destinationPath)) { 
    New-Item -ItemType Directory -Path $destinationPath 
} 

Copy-Item -Path $sourceVHDPath -Destination $newVHDPath 

# --- Création de la VM --- 

New-VM -Name $new ` 

       -MemoryStartupBytes $source.MemoryStartup ` 
       -Generation $source.Generation ` 
       -SwitchName (Get-VMNetworkAdapter -VMName $source.Name).SwitchName ` 
       -VHDPath $newVHDPath ` 
       -Path "C:\HYPERV" 

# --- Gestion du Lecteur DVD --- 

$sourceISO = (Get-VMDvdDrive -VMName $src).Path 

if ($sourceISO) { 
    Add-VMDvdDrive -VMName $new -Path $sourceISO 
} else { 
    Add-VMDvdDrive -VMName $new 
} 

# --- Paramètres restants --- 

Set-VMProcessor -VMName $new -Count $source.ProcessorCount 
Set-VMMemory -VMName $new -DynamicMemoryEnabled $true 
Disable-VMIntegrationService -VMName $new -Name "Time Synchronization" 
Enable-VMIntegrationService -VMName $new -Name "Guest Service Interface" 
Set-VM -Name $new -AutomaticCheckpointsEnabled $true -AutomaticStopAction ShutDown 
Set-VM -Name $new -AutomaticStartAction Nothing
```


# 09-03-2026
## Exemple de commandes Powershell

```powershell
# 
# Windows PowerShell script for AD DS Deployment 
# 
 
Import-Module ADDSDeployment 
Install-ADDSForest ` 
	-CreateDnsDelegation:$false ` 
	-DatabasePath "C:\Windows\NTDS" ` 
	-DomainMode "WinThreshold" ` 
	-DomainName "g3-kahn.local" ` 
	-DomainNetbiosName "G3-KAHN" ` 
	-ForestMode "WinThreshold" ` 
	-InstallDns:$true ` 
	-LogPath "C:\Windows\NTDS" ` 
	-NoRebootOnCompletion:$false ` 
	-SysvolPath "C:\Windows\SYSVOL" ` 
	-Force:$true 
```

## Groupe 1

## Groupe 2

# 14-04-2025

## Groupe 1

```powershell
# --- Définition des variables --- 

$ScopeName = "Branch Office" 
$ScopeId = "10.31.1.0" # L'identifiant de l'étendue correspond à l'adresse du réseau 
$StartIP = "10.31.1.100" 
$EndIP = "10.31.1.200" 
$SubnetMask = "255.255.255.0" 
$ExclusionStart = "10.31.1.195" 
$ExclusionEnd = "10.31.1.200" 
$Gateway = "10.31.1.1" 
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

Write-Host "Configuration des options 006 et 015 au niveau du serveur..." -ForegroundColor Cyan 
Set-DhcpServerv4OptionValue -DnsServer $DnsServers -DnsDomain $DomainName 

# --- 6. Activation de l'étendue --- 

Write-Host "Activation de l'étendue..." -ForegroundColor Cyan 
Set-DhcpServerv4Scope -ScopeId $ScopeId -State Active 
Write-Host "Configuration de l'étendue terminée." -ForegroundColor Green 
```

## Groupe 2

```powershell
$ScopeName   = "Plage test" 
$NetworkId   = "10.31.2.0" 
$SubnetMask  = "255.255.255.0" 
$StartRange  = "10.31.2.100" 
$EndRange    = "10.31.2.200" 
$Gateway     = "10.31.2.1" 
$DnsServers  = "10.31.2.11", "10.31.2.12" 
$DomainName  = "g2-kahn.local" 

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

Write-Host "Terminé ! Tout est configuré proprement." -ForegroundColor Green
```

# 16-04-2026

### Groupe 1

```powershell
$new = "G1-RTR1" 
$destinationPath = "C:\HYPERV\$new" 
$newVHDPath = "$destinationPath\$new.vhdx" 
$isoPath = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso" 

# --- ÉTAPE 1 : Création du dossier --- 

if (!(Test-Path $destinationPath)) { 
    New-Item -ItemType Directory -Path $destinationPath | Out-Null 
} 

# --- ÉTAPE 2 : Création de la VM --- 

New-VM -Name $new ` 
    -MemoryStartupBytes 2GB ` 
    -Generation 2 ` 
    -NewVHDPath $newVHDPath ` 
    -NewVHDSizeBytes 127GB ` 
    -SwitchName "SWITCH-VM-LAN1" ` 
    -Path "C:\HYPERV" 

# --- ÉTAPE 3 : Cartes réseau --- 

$firstAdapter = Get-VMNetworkAdapter -VMName $new | Select-Object -First 1 
if ($firstAdapter) { 
    Rename-VMNetworkAdapter -VMNetworkAdapter $firstAdapter -NewName "LAN1" 
} 

Add-VMNetworkAdapter -VMName $new -Name "LAN2" -SwitchName "SWITCH-VM-WAN" 

# --- ÉTAPE 4 : Lecteur DVD --- 

if (Test-Path $isoPath) { 
    Add-VMDvdDrive -VMName $new -Path $isoPath 
    Set-VMFirmware -VMName $new -FirstBootDevice (Get-VMDvdDrive -VMName $new) 
} 

else { 
    Write-Host "ISO introuvable : $isoPath" 
} 

# --- ÉTAPE 5 : Paramètres restants --- 

Set-VMProcessor -VMName $new -Count 2 
Set-VMMemory -VMName $new -DynamicMemoryEnabled $true -StartupBytes 2GB -MinimumBytes 512MB -MaximumBytes 4GB 
Set-VM -Name $new -AutomaticCheckpointsEnabled $true -AutomaticStopAction ShutDown -AutomaticStartAction Nothing 

# --- ÉTAPE 6 : Services d’intégration sans dépendre de la langue --- 

$svcTime = Get-VMIntegrationService -VMName $new | Where-Object { $_.Name -like "*heure*" -or $_.Name -like "*time*" } 
$svcGuest = Get-VMIntegrationService -VMName $new | Where-Object { $_.Name -like "*invit*" -or $_.Name -like "*guest*" } 

if ($svcTime) { 
    Disable-VMIntegrationService -VMName $new -Name $svcTime.Name 
} 

if ($svcGuest) { 
    Enable-VMIntegrationService -VMName $new -Name $svcGuest.Name 
}
```

