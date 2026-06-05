# TP Noté — Scripts PowerShell : Création et configuration de VM Hyper-V

**Objet du mail :** `[ESI 1 2025-2026][G2][Windows avancé] : TP scripts PowerShell création et configuration VM Hyper-V`

---

## Introduction

Ce document décrit la procédure complète de création et configuration de machines virtuelles Hyper-V à l'aide de scripts **Windows PowerShell 5.1**. Les opérations sont organisées en quatre parties :

1. Création des switches virtuels
2. Création et installation des VM à partir d'un fichier CSV
3. Reconnexion des cartes réseau des VM existantes
4. Jonction des VM au domaine **G2-KAHN.local**

> **Prérequis :** Exécuter tous les scripts en tant qu'Administrateur sur l'hôte Hyper-V (`HYPERV1`, groupe 2).

---

## Partie 1 — Création des switches virtuels

Deux switches virtuels sont à créer : un switch **Private** pour le réseau interne des VM, et un switch **External** connecté à la carte physique `LAN-VM` pour l'accès WAN.

```powershell
# ============================================================
# Script 1 — Création des switches virtuels
# ============================================================

# Switch interne (isolé, pas d'accès à l'hôte ni au réseau physique)
New-VMSwitch -Name "SWITCH-LAN-VM2" -SwitchType Private
Write-Host "Switch SWITCH-LAN-VM2 (Private) créé." -ForegroundColor Green

# Switch externe connecté à la carte physique LAN-VM
New-VMSwitch -Name "SWITCH-WAN" -SwitchType External -NetAdapterName "LAN-VM" -AllowManagementOS $false
Write-Host "Switch SWITCH-WAN (External > LAN-VM) créé." -ForegroundColor Green

# Vérification
Get-VMSwitch | Select-Object Name, SwitchType | Format-Table -AutoSize
```

**Résultat attendu :**

| Nom du switch  | Type     | Carte physique |
| -------------- | -------- | -------------- |
| SWITCH-LAN-VM2 | Private  | —              |
| SWITCH-WAN     | External | LAN-VM         |

---

## Partie 2 — Création des VM depuis un fichier CSV

### 2.1 — Fichier CSV source

Enregistrer le fichier suivant sous `C:\HYPER-V\VMs_G2.csv` :

```csv
VMName,OS,Hostname,ROLES,VMPath,VMNetworkAdapter,SwitchName,IPAddress,DynamicMemoryEnabled,MemoryStartupBytes,MemoryMinimumBytes,MemoryMaximumBytes,ProcessorCount,SnapshotLocation,SmartPagingFilePath,VHDPath,VHDSizeBytes,VMGeneration,AutomaticStartAction,AutomaticStopAction,AutomaticStartDelay,AutomaticCheckpointsEnabled,IntegrationServiceToDisable,IntegrationServiceToEnable
KAHN-G2-SRV1,WIN2022-DATA-US-GUI,SRV1,IIS,C:\HYPER-V,LAN1,SWITCH-LAN-VM2,10.31.2.33/24,true,2GB,2GB,4GB,4,C:\HYPER-V\$VMName,C:\HYPER-V\$VMName,$VMPath\$VMName\$VMName_Disk1.vhdx,127GB,2,Start,ShutDown,300,$false,Time Synchronization,Guest Service Interface
KAHN-G2-SRV1,,,,,,,,,,,,,,,$VMPath\$VMName\$VMName_Disk2.vhdx,127GB,,,,,,,,
KAHN-G2-RTR,WIN2022-DATA-US-GUI,RTR,NAT Router / VPN,C:\HYPER-V,LAN1,SWITCH-LAN-VM2,10.31.2.254/24,true,1GB,512MB,4GB,2,C:\HYPER-V\$VMName,C:\HYPER-V\$VMName,$VMPath\$VMName\$VMName_Disk1.vhdx,127GB,2,Start,ShutDown,300,$false,Time Synchronization,Guest Service Interface
KAHN-G2-RTR,,,,,,,,,,,,,,,,,,,,,,LAN2,SWITCH-WAN,DHCP,,,,,
```



### 2.2 — Script de création des VM

```powershell
# ============================================================
# Script 2 — Création des VM depuis le fichier CSV
# ============================================================

$IsoPath = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
$CsvPath = "C:\HYPER-V\VMs_G2.csv"

$data = Import-Csv -Path $CsvPath

# Récupérer la liste des VM uniques à créer
$vmNames = $data | Where-Object { $_.VMName -ne "" -and $_.VMPath -ne "" } |
           Select-Object -ExpandProperty VMName -Unique

foreach ($vmName in $vmNames) {
    $rows = $data | Where-Object { $_.VMName -eq $vmName }
    $main = $rows | Where-Object { $_.VMPath -ne "" } | Select-Object -First 1

    # --- Résolution des chemins ---
    $VMPath   = $main.VMPath
    $VmFolder = "$VMPath\$vmName"

    if (!(Test-Path $VmFolder)) {
        New-Item -ItemType Directory -Path $VmFolder | Out-Null
    }

    # --- Création de la VM principale ---
    $memStart = [int64]($main.MemoryStartupBytes -replace "GB","") * 1GB

    Write-Host "`nCréation de la VM : $vmName" -ForegroundColor Cyan

    New-VM -Name $vmName `
           -MemoryStartupBytes $memStart `
           -Generation ([int]$main.VMGeneration) `
           -Path $VMPath `
           -NoVHD

    # --- Ajout des disques VHD ---
    foreach ($row in $rows) {
        if ($row.VHDPath -ne "") {
            $vhdResolved = $row.VHDPath `
                -replace '\$VMPath', $VMPath `
                -replace '\$VMName', $vmName

            $vhdSize = [int64]($row.VHDSizeBytes -replace "GB","") * 1GB

            $vhdDir = Split-Path $vhdResolved -Parent
            if (!(Test-Path $vhdDir)) {
                New-Item -ItemType Directory -Path $vhdDir | Out-Null
            }

            New-VHD -Path $vhdResolved -SizeBytes $vhdSize -Dynamic | Out-Null
            Add-VMHardDiskDrive -VMName $vmName -Path $vhdResolved
            Write-Host "  Disque ajouté : $vhdResolved" -ForegroundColor Gray
        }
    }

    # --- Cartes réseau ---
    # Renommer la carte par défaut en LAN1 et la connecter
    $defaultNic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    Rename-VMNetworkAdapter -VMNetworkAdapter $defaultNic -NewName "LAN1"
    Connect-VMNetworkAdapter -VMName $vmName -Name "LAN1" -SwitchName $main.SwitchName

    # Ajouter LAN2 si une deuxième ligne NIC existe (ex : KAHN-G2-RTR)
    $nic2Row = $rows | Where-Object { $_.VMNetworkAdapter -eq "LAN2" -and $_.SwitchName -ne "" }
    if ($nic2Row) {
        Add-VMNetworkAdapter -VMName $vmName -Name "LAN2" -SwitchName $nic2Row.SwitchName
        Write-Host "  Carte LAN2 ajoutée sur $($nic2Row.SwitchName)" -ForegroundColor Gray
    }

    # --- Processeurs ---
    Set-VMProcessor -VMName $vmName -Count ([int]$main.ProcessorCount)

    # --- Mémoire dynamique ---
    if ($main.DynamicMemoryEnabled -eq "true") {
        $memMin = [int64]($main.MemoryMinimumBytes -replace "GB","" -replace "MB","") 
        $memMax = [int64]($main.MemoryMaximumBytes -replace "GB","" -replace "MB","")
        # Conversion correcte MB / GB
        $memMinBytes = if ($main.MemoryMinimumBytes -match "MB") { $memMin * 1MB } else { $memMin * 1GB }
        $memMaxBytes = if ($main.MemoryMaximumBytes -match "MB") { $memMax * 1MB } else { $memMax * 1GB }

        Set-VMMemory -VMName $vmName `
                     -DynamicMemoryEnabled $true `
                     -MinimumBytes $memMinBytes `
                     -MaximumBytes $memMaxBytes
    }

    # --- Emplacements snapshots et paging ---
    $snapshotPath    = $main.SnapshotLocation -replace '\$VMName', $vmName
    $smartPagingPath = $main.SmartPagingFilePath -replace '\$VMName', $vmName

    Set-VM -Name $vmName `
           -SnapshotFileLocation $snapshotPath `
           -SmartPagingFilePath  $smartPagingPath `
           -AutomaticStartAction $main.AutomaticStartAction `
           -AutomaticStartDelay  ([int]$main.AutomaticStartDelay) `
           -AutomaticStopAction  $main.AutomaticStopAction `
           -AutomaticCheckpointsEnabled ([System.Convert]::ToBoolean($main.AutomaticCheckpointsEnabled))

    # --- Services d'intégration ---
    $svcDisable = $main.IntegrationServiceToDisable
    $svcEnable  = $main.IntegrationServiceToEnable

    $svcDis = Get-VMIntegrationService -VMName $vmName |
              Where-Object { $_.Name -like "*$svcDisable*" }
    if ($svcDis) {
        Disable-VMIntegrationService -VMName $vmName -Name $svcDis.Name
        Write-Host "  Service désactivé : $($svcDis.Name)" -ForegroundColor Yellow
    }

    $svcEna = Get-VMIntegrationService -VMName $vmName |
              Where-Object { $_.Name -like "*$svcEnable*" }
    if ($svcEna) {
        Enable-VMIntegrationService -VMName $vmName -Name $svcEna.Name
        Write-Host "  Service activé : $($svcEna.Name)" -ForegroundColor Yellow
    }

    # --- Lecteur DVD + Boot ISO ---
    if (Test-Path $IsoPath) {
        Add-VMDvdDrive -VMName $vmName -Path $IsoPath
        Set-VMFirmware -VMName $vmName -FirstBootDevice (Get-VMDvdDrive -VMName $vmName)
        Write-Host "  ISO monté et boot configuré." -ForegroundColor Gray
    }

    Write-Host "VM $vmName créée avec succès." -ForegroundColor Green
}

Write-Host "`nToutes les VM ont été créées." -ForegroundColor Green
Get-VM | Select-Object Name, State, MemoryStartup, ProcessorCount | Format-Table -AutoSize
```

**VM créées :**

| Nom de la VM | Rôle            | LAN1 (Switch)  | LAN2 (Switch) | IP LAN1        |
| ------------ | --------------- | -------------- | ------------- | -------------- |
| KAHN-G2-SRV1 | IIS             | SWITCH-LAN-VM2 | —             | 10.31.2.33/24  |
| KAHN-G2-RTR  | NAT Router /VPN | SWITCH-LAN-VM2 | SWITCH-WAN    | 10.31.2.254/24 |

---

## Partie 3 — Reconnexion des cartes réseau des VM existantes

Les VM **G2-CL1**, **G2-DC1** et **G2-DC2** doivent avoir leur carte réseau virtuelle reconnectée au nouveau switch `SWITCH-LAN-VM2`.

```powershell
# ============================================================
# Script 3 — Reconnexion des cartes réseau existantes
# ============================================================

$vmsToReconnect = @("G2-CL1", "G2-DC1", "G2-DC2")
$targetSwitch   = "SWITCH-LAN-VM2"

foreach ($vmName in $vmsToReconnect) {
    Write-Host "Reconnexion de $vmName vers $targetSwitch..." -ForegroundColor Cyan

    # Récupère la première carte réseau de la VM
    $nic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1

    if ($nic) {
        Connect-VMNetworkAdapter -VMNetworkAdapter $nic -SwitchName $targetSwitch
        Write-Host "  OK : $vmName connectée à $targetSwitch" -ForegroundColor Green
    } else {
        Write-Warning "  Aucune carte réseau trouvée pour $vmName"
    }
}

# Vérification
Write-Host "`nVérification des connexions :" -ForegroundColor Cyan
foreach ($vmName in $vmsToReconnect) {
    Get-VMNetworkAdapter -VMName $vmName |
        Select-Object @{N="VM";E={$_.VMName}}, Name, SwitchName |
        Format-Table -AutoSize
}
```

---

## Partie 4 — Jonction des VM au domaine G2-KAHN.local

Les VM **KAHN-G2-SRV1** et **KAHN-G2-RTR** doivent être jointes au domaine `G2-KAHN.local`. Ce script est à exécuter **depuis chaque VM** (après installation de l'OS), en étant connecté avec un compte administrateur du domaine.

```powershell
# ============================================================
# Script 4 — Jonction au domaine G2-KAHN.local
# ============================================================
# À exécuter localement sur chaque VM (KAHN-G2-SRV1 et KAHN-G2-RTR)
# après installation de Windows Server 2022.

$DomainName = "G2-KAHN.local"

# Saisie des identifiants du compte administrateur du domaine
$Credential = Get-Credential -Message "Entrez les identifiants administrateur du domaine $DomainName"

# Jonction au domaine avec redémarrage automatique
Add-Computer -DomainName $DomainName `
             -Credential $Credential `
             -Restart `
             -Force

Write-Host "La machine va redémarrer et rejoindre le domaine $DomainName." -ForegroundColor Green
```

> **Note :** S'assurer avant l'exécution que :
> - Le contrôleur de domaine (`G2-DC1`) est démarré et joignable.
> - La passerelle par défaut et le DNS de chaque VM pointent vers `10.31.2.11` (DC1).
> - Le pare-feu Windows autorise les communications entre les VM sur `SWITCH-LAN-VM2`.

---

## Récapitulatif de l'architecture réseau

```
                    [Internet / Réseau physique]
                              |
                        [SWITCH-WAN]          ← External (LAN-VM)
                              |
                       [KAHN-G2-RTR]          ← NAT Router / VPN
                    LAN1: 10.31.2.254/24
                              |
                    [SWITCH-LAN-VM2]          ← Private
          __________|__________|__________
         |           |          |          |
   [G2-DC1]     [G2-DC2]   [G2-CL1]  [KAHN-G2-SRV1]
  10.31.2.11   10.31.2.12             10.31.2.33
                                      (IIS)
```

---

## Ordre d'exécution recommandé

1. `Script 1` — Créer les switches virtuels sur l'hôte Hyper-V
2. `Script 2` — Créer les VM KAHN-G2-SRV1 et KAHN-G2-RTR depuis le CSV
3. `Script 3` — Reconnecter G2-CL1, G2-DC1, G2-DC2 sur SWITCH-LAN-VM2
4. Installer Windows Server 2022 sur KAHN-G2-SRV1 et KAHN-G2-RTR
5. `Script 4` — Joindre les deux nouvelles VM au domaine G2-KAHN.local
