---
cssclasses:
  - note-limayrac
---
# Procédure — Scripts PowerShell : création et configuration de VM Hyper-V

**Auteur :** Guillaume Adsuar — Groupe 2 — ESI 1 2025-2026
**Environnement :** Hyper-V (hôte `HYPERV1`), Windows PowerShell **5.1**, domaine `G2-KAHN.local`

---

## Introduction

Cette procédure décrit la création et la configuration de machines virtuelles Hyper-V à l'aide de scripts **Windows PowerShell 5.1**, organisés en quatre étapes :

1. Création des **switches virtuels** (depuis un fichier CSV)
2. Création et installation des **VM** (depuis un fichier CSV)
3. **Reconnexion** des cartes réseau des VM existantes au switch `SWITCH-LAN-VM2`
4. **Jonction** des nouvelles VM au domaine `G2-KAHN.local`

Tous les scripts sont **idempotents** : ils vérifient l'état avant d'agir et peuvent être relancés sans créer de doublon.

> **Prérequis :** exécuter les scripts en tant qu'**Administrateur** sur l'hôte Hyper-V `HYPERV1`.
> Les fichiers CSV (`Switches.csv` et `VMs_G2.csv`) doivent être copiés dans `C:\HYPER-V\`.

---

## Organisation des fichiers

```
Projet-1 - Infra M.AYNE/
├── Config.ps1          # Variables centralisées (hôte, réseau, domaine, chemins)
├── Deploy-All.ps1      # Orchestrateur (optionnel — pilotage distant via WinRM)
├── data/
│   ├── Switches.csv    # Définition des switches virtuels
│   └── VMs_G2.csv      # Définition des VM
└── scripts/
    ├── 01_Create-Switches.ps1   # Étape 1
    ├── 02_Create-VMs.ps1        # Étape 2
    ├── 03_Reconnect-NICs.ps1    # Étape 3
    └── 04_Join-Domain.ps1       # Étape 4
```

---

## Étape 1 — Création des switches virtuels

Deux switches sont créés : un **Private** pour le réseau interne des VM, un **External** relié à la carte physique `LAN-VM` pour l'accès WAN.

### Fichier source — `C:\HYPER-V\Switches.csv`

```csv
SwitchName,SwitchType,NetAdapterName,AllowManagementOS,Description
SWITCH-LAN-VM2,Private,,,Reseau LAN interne des VM (10.31.2.0/24)
SWITCH-WAN,External,LAN-VM,false,Acces WAN via la carte physique LAN-VM
```

### Exécution

```powershell
# Sur HYPERV1, PowerShell en Administrateur
Copy-Item .\data\Switches.csv C:\HYPER-V\
.\scripts\01_Create-Switches.ps1 -CsvPath C:\HYPER-V\Switches.csv
```

### Principe du script (`01_Create-Switches.ps1`)

Le script lit le CSV et crée chaque switch s'il n'existe pas déjà :

```powershell
function New-SwitchIfAbsent {
    param([string]$Name, [string]$Type, [string]$NIC = "", [bool]$AllowMgmt = $false)

    if (Get-VMSwitch -Name $Name -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] '$Name' existe déjà." -ForegroundColor Yellow
        return
    }
    switch ($Type) {
        "Private"  { New-VMSwitch -Name $Name -SwitchType Private | Out-Null }
        "Internal" { New-VMSwitch -Name $Name -SwitchType Internal | Out-Null }
        "External" { New-VMSwitch -Name $Name -SwitchType External -NetAdapterName $NIC -AllowManagementOS $AllowMgmt | Out-Null }
    }
    Write-Host "  [OK] Switch '$Name' ($Type) créé." -ForegroundColor Green
}

$switches = Import-Csv -Path $CsvPath
foreach ($sw in $switches) {
    $allowMgmt = if ($sw.AllowManagementOS -eq "true") { $true } else { $false }
    New-SwitchIfAbsent -Name $sw.SwitchName -Type $sw.SwitchType -NIC $sw.NetAdapterName -AllowMgmt $allowMgmt
}
```

### Résultat attendu

| Nom du switch  | Type     | Carte physique |
| -------------- | -------- | -------------- |
| SWITCH-LAN-VM2 | Private  | —              |
| SWITCH-WAN     | External | LAN-VM         |

---

## Étape 2 — Création des VM depuis un fichier CSV

### Fichier source — `C:\HYPER-V\VMs_G2.csv`

```csv
VMName,OS,Hostname,ROLES,VMPath,VMNetworkAdapter,SwitchName,IPAddress,DynamicMemoryEnabled,MemoryStartupBytes,MemoryMinimumBytes,MemoryMaximumBytes,ProcessorCount,SnapshotLocation,SmartPagingFilePath,VHDPath,VHDSizeBytes,VMGeneration,AutomaticStartAction,AutomaticStopAction,AutomaticStartDelay,AutomaticCheckpointsEnabled,IntegrationServiceToDisable,IntegrationServiceToEnable
KAHN-G2-SRV1,WIN2022-DATA-US-GUI,SRV1,IIS,C:\HYPER-V,LAN1,SWITCH-LAN-VM2,10.31.2.33/24,true,2GB,2GB,4GB,4,C:\HYPER-V\KAHN-G2-SRV1,C:\HYPER-V\KAHN-G2-SRV1,C:\HYPER-V\KAHN-G2-SRV1\KAHN-G2-SRV1_Disk1.vhdx,127GB,2,Start,ShutDown,300,false,Time Synchronization,Guest Service Interface
KAHN-G2-SRV1,,,,,,,,,,,,,,,,C:\HYPER-V\KAHN-G2-SRV1\KAHN-G2-SRV1_Disk2.vhdx,127GB,,,,,,
KAHN-G2-RTR,WIN2022-DATA-US-GUI,RTR,NAT Router / VPN,C:\HYPER-V,LAN1,SWITCH-LAN-VM2,10.31.2.254/24,true,1GB,512MB,4GB,2,C:\HYPER-V\KAHN-G2-RTR,C:\HYPER-V\KAHN-G2-RTR,C:\HYPER-V\KAHN-G2-RTR\KAHN-G2-RTR_Disk1.vhdx,127GB,2,Start,ShutDown,300,false,Time Synchronization,Guest Service Interface
KAHN-G2-RTR,,,,,LAN2,SWITCH-WAN,DHCP,,,,,,,,,,,,,,,,
```

> Une **2e ligne** par VM permet de décrire un disque supplémentaire (KAHN-G2-SRV1 → `Disk2`)
> ou une 2e carte réseau (KAHN-G2-RTR → `LAN2` sur `SWITCH-WAN`).

### Exécution

```powershell
Copy-Item .\data\VMs_G2.csv C:\HYPER-V\
.\scripts\02_Create-VMs.ps1 -CsvPath C:\HYPER-V\VMs_G2.csv `
                            -IsoPath "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
```

### Ce que fait le script (`02_Create-VMs.ps1`)

Pour chaque VM unique du CSV :

1. **Skip** si la VM existe déjà (idempotence).
2. Crée la VM (`New-VM -NoVHD`) avec la génération et la RAM de démarrage.
3. Crée et attache chaque disque VHD (`New-VHD -Dynamic` + `Add-VMHardDiskDrive`).
4. Renomme la 1re carte en **LAN1** et la connecte au switch ; ajoute **LAN2** si présent.
5. Définit le nombre de **vCPU** et la **mémoire dynamique** (min/max).
6. Applique snapshots, smart paging, démarrage/arrêt automatiques, checkpoints.
7. Active/désactive les **services d'intégration** (Time Synchronization / Guest Service Interface).
8. Monte l'**ISO** et configure le boot DVD.

### VM créées

| Nom de la VM | Rôle            | vCPU | RAM         | LAN1           | LAN2       | IP             |
| ------------ | --------------- | ---- | ----------- | -------------- | ---------- | -------------- |
| KAHN-G2-SRV1 | IIS             | 4    | 2 → 4 GB    | SWITCH-LAN-VM2 | —          | 10.31.2.33/24  |
| KAHN-G2-RTR  | NAT Router /VPN | 2    | 512 MB→4 GB | SWITCH-LAN-VM2 | SWITCH-WAN | 10.31.2.254/24 |

---

## Étape 3 — Reconnexion des cartes réseau des VM existantes

Les VM **G2-CL1**, **G2-DC1** et **G2-DC2** voient leur carte réseau reconnectée à `SWITCH-LAN-VM2`.

### Exécution

```powershell
.\scripts\03_Reconnect-NICs.ps1 -VMNames "G2-CL1","G2-DC1","G2-DC2" -TargetSwitch "SWITCH-LAN-VM2"
```

### Principe du script (`03_Reconnect-NICs.ps1`)

```powershell
foreach ($vmName in $VMNames) {
    $nic = Get-VMNetworkAdapter -VMName $vmName | Select-Object -First 1
    if ($nic.SwitchName -eq $TargetSwitch) {
        Write-Host "  [SKIP] Déjà connectée à '$TargetSwitch'." -ForegroundColor Yellow
    } else {
        Connect-VMNetworkAdapter -VMNetworkAdapter $nic -SwitchName $TargetSwitch
        Write-Host "  [OK] '$vmName' → '$TargetSwitch'" -ForegroundColor Green
    }
}
```

> Le script vérifie au préalable que `SWITCH-LAN-VM2` existe (sinon il s'arrête en demandant
> d'exécuter d'abord l'étape 1).

---

## Étape 4 — Jonction des VM au domaine `G2-KAHN.local`

Après installation de Windows Server 2022 sur **KAHN-G2-SRV1** et **KAHN-G2-RTR**, ces VM sont jointes au domaine. Ce script s'exécute **localement sur chaque VM**.

### Exécution (sur chaque nouvelle VM)

```powershell
.\scripts\04_Join-Domain.ps1 -DomainName "G2-KAHN.local" -DnsServer "10.31.2.11"
```

### Principe du script (`04_Join-Domain.ps1`)

1. **Skip** si la VM est déjà membre du domaine.
2. Pointe le **DNS** vers le contrôleur de domaine `10.31.2.11` (G2-DC1).
3. Teste la **résolution DNS** du domaine.
4. Demande les identifiants administrateur, puis joint et redémarre :

```powershell
$secPass    = ConvertTo-SecureString $AdminPass -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential($AdminUser, $secPass)
Add-Computer -DomainName $DomainName -Credential $credential -Restart -Force
```

> **Prérequis avant l'étape 4 :**
> - Le contrôleur de domaine `G2-DC1` (10.31.2.11) est démarré et joignable.
> - Le DNS de chaque VM pointe vers `10.31.2.11`.
> - Le pare-feu autorise les communications sur `SWITCH-LAN-VM2`.

---

## Architecture réseau finale

```
                    [Internet / Réseau physique]
                              │
                        [SWITCH-WAN]          ← External (carte LAN-VM)
                              │
                       [KAHN-G2-RTR]          ← NAT Router / VPN
                    LAN1: 10.31.2.254/24
                              │
                    [SWITCH-LAN-VM2]          ← Private
        ┌────────────┬────────┴────────┬────────────────┐
   [G2-DC1]     [G2-DC2]          [G2-CL1]        [KAHN-G2-SRV1]
  10.31.2.11   10.31.2.12                          10.31.2.33 (IIS)
```

---

## Ordre d'exécution récapitulatif

| # | Action | Où | Script |
|---|--------|-----|--------|
| 1 | Créer les switches | HYPERV1 | `01_Create-Switches.ps1` |
| 2 | Créer les VM | HYPERV1 | `02_Create-VMs.ps1` |
| 3 | Reconnecter les NIC | HYPERV1 | `03_Reconnect-NICs.ps1` |
| — | *Installer Windows Server 2022* | KAHN-G2-SRV1, KAHN-G2-RTR | *(manuel / sans surveillance)* |
| 4 | Joindre au domaine | chaque nouvelle VM | `04_Join-Domain.ps1` |

---

## Annexe — Lancement automatisé (optionnel)

Plutôt que d'exécuter les 4 scripts manuellement sur HYPERV1, l'orchestrateur `Deploy-All.ps1`
permet de tout piloter **depuis un poste de contrôle** via WinRM (copie des scripts + des CSV,
puis exécution distante). Cf. `README.md` (Mode 2). Pour le TP, l'exécution directe ci-dessus
(Mode 1) suffit et ne nécessite aucune configuration réseau préalable.

```powershell
.\Deploy-All.ps1                  # Toutes les étapes
.\Deploy-All.ps1 -Step Switches   # Étape 1 seulement
.\Deploy-All.ps1 -Step VMs        # Étape 2 seulement
.\Deploy-All.ps1 -Step Network    # Étape 3 seulement
.\Deploy-All.ps1 -Step DomainJoin # Étape 4 seulement
```
