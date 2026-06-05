# PowerShell-AD-InterSites

Déploiement automatisé de l'infrastructure Active Directory inter-sites **Paris ↔ Nantes**.

## Architecture du lab Hyper-V

```
                              Hôte Hyper-V
┌──────────────────────────────────────────────────────────────────────────┐
│                                                                          │
│   SWITCH-LAN-PARIS (Private)           SWITCH-LAN-NANTES (Private)       │
│        10.10.1.0/24                          10.10.2.0/24                 │
│            │                                     │                       │
│   ┌────────┴────────┐                   ┌────────┴────────┐              │
│   │  SRV-DC-PARIS   │                   │ SRV-RODC-NANTES │              │
│   │  WinSrv 2019    │                   │ WinSrv 2019 Core│              │
│   │  RWDC, DNS, GC  │                   │ RODC, DNS       │              │
│   │  10.10.1.10     │                   │ 10.10.2.10      │              │
│   │  Disk D: (DATA) │                   │                 │              │
│   └─────────────────┘                   └─────────────────┘              │
│            │                                     │                       │
│   ┌────────┴────────┐                   ┌────────┴────────┐              │
│   │   CL-PARIS      │                   │   CL-NANTES     │              │
│   │   Win 10         │                   │   Win 10        │              │
│   │   10.10.1.50    │                   │   10.10.2.50    │              │
│   └─────────────────┘                   └─────────────────┘              │
│            │                                     │                       │
│   ┌────────┴────────┐    SWITCH-WAN     ┌────────┴────────┐              │
│   │   FW-PARIS      │◄── (Internal) ──►│   FW-NANTES     │              │
│   │   OPNsense      │   VPN IPsec      │   OPNsense      │              │
│   │   GW: 10.10.1.1 │   AES-256        │   GW: 10.10.2.1 │              │
│   └─────────────────┘                   └─────────────────┘              │
│                                                                          │
│   Domaine : hygie31.local                                                │
└──────────────────────────────────────────────────────────────────────────┘
```

## Structure du projet

```
PowerShell-AD-InterSites/
├── Config.ps1                          # Configuration centralisée (Hyper-V + AD)
├── Deploy-All.ps1                      # Orchestrateur principal
├── README.md                           # Ce fichier
├── data/
│   ├── VMs.csv                         # Définition des VMs Hyper-V
│   ├── Users.csv                       # Utilisateurs à créer
│   ├── Groups.csv                      # Groupes à créer
│   └── GroupMembers.csv                # Appartenance aux groupes
└── scripts/
    ├── 00a_Create-Switches.ps1         # Switches virtuels Hyper-V
    ├── 00b_Create-VMs.ps1              # Création des VMs depuis VMs.csv
    ├── 01_Install-ADDS-Paris.ps1       # Installation ADDS + promotion DC Paris
    ├── 02_Configure-Storage.ps1        # Création du lecteur D: sur Paris
    ├── 03_Create-AD-Structure.ps1      # Sites, OUs, Groupes, Utilisateurs
    ├── 04_Install-RODC-Nantes.ps1      # Installation RODC sur Nantes (Core)
    ├── 05_Configure-Replication.ps1    # Réplication AD entre les sites
    ├── 06_Configure-VPN.ps1            # Configuration VPN IPsec OPNsense
    ├── 07_Configure-GPO.ps1            # GPO : horaires, USB, déploiement f.lux
    └── 08_Verify-Infrastructure.ps1    # Vérification complète
```

## Utilisation

### Mode 1 — Orchestration complète

```powershell
.\Deploy-All.ps1                # Toutes les étapes
```

### Mode 2 — Étape par étape

```powershell
.\Deploy-All.ps1 -Step HyperV        # 0. Provisionnement lab Hyper-V
.\Deploy-All.ps1 -Step ADDS          # 1. Installation ADDS Paris
.\Deploy-All.ps1 -Step Storage       # 2. Lecteur D:
.\Deploy-All.ps1 -Step ADStructure   # 3. Sites, OUs, Users, Groups
.\Deploy-All.ps1 -Step RODC          # 4. RODC Nantes
.\Deploy-All.ps1 -Step Replication   # 5. Réplication
.\Deploy-All.ps1 -Step VPN           # 6. VPN IPsec
.\Deploy-All.ps1 -Step GPO           # 7. GPO
.\Deploy-All.ps1 -Step Verify        # 8. Vérification
```

### Mode 3 — Exécution individuelle

```powershell
.\scripts\00a_Create-Switches.ps1    # Sur l'hôte Hyper-V
.\scripts\00b_Create-VMs.ps1         # Sur l'hôte Hyper-V
.\scripts\01_Install-ADDS-Paris.ps1  # Sur SRV-DC-PARIS
# etc.
```

## Ordre d'exécution recommandé

| # | Script | Serveur cible | Prérequis |
|---|--------|---------------|-----------|
| 0a | `00a_Create-Switches.ps1` | Hôte Hyper-V | Hyper-V activé |
| 0b | `00b_Create-VMs.ps1` | Hôte Hyper-V | Étape 0a, ISOs disponibles |
| — | *Installation des OS* | *Toutes les VMs* | *Étape 0b, boot sur ISO* |
| 1 | `01_Install-ADDS-Paris.ps1` | SRV-DC-PARIS | OS installé |
| 2 | `02_Configure-Storage.ps1` | SRV-DC-PARIS | Disque 2 attaché |
| 3 | `03_Create-AD-Structure.ps1` | SRV-DC-PARIS | Étape 1 terminée |
| 4 | `06_Configure-VPN.ps1` | Poste admin | OPNsense installé |
| 5 | `04_Install-RODC-Nantes.ps1` | SRV-RODC-NANTES | Étapes 1, 3, VPN actif |
| 6 | `05_Configure-Replication.ps1` | SRV-DC-PARIS | Étapes 1, 4 terminées |
| 7 | `07_Configure-GPO.ps1` | SRV-DC-PARIS | Étapes 1, 3 terminées |
| 8 | `08_Verify-Infrastructure.ps1` | SRV-DC-PARIS | Toutes les étapes |

## Configuration

Toute la configuration est centralisée dans `Config.ps1` :

| Paramètre | Valeur par défaut |
|-----------|-------------------|
| Hôte Hyper-V | `192.168.100.2` |
| Domaine | `hygie31.local` |
| NetBIOS | `HYGIE31` |
| IP Paris | `10.10.1.10/24` |
| IP Nantes | `10.10.2.10/24` |
| Switch Paris | `SWITCH-LAN-PARIS` (Private) |
| Switch Nantes | `SWITCH-LAN-NANTES` (Private) |
| Switch WAN | `SWITCH-WAN` (Internal) |
| VPN | IPsec AES-256 / SHA256 / DH14 |
| Lecteur données | `D:` (NTFS, label DATA) |

> **Important** : Adaptez l'IP de l'hôte Hyper-V, les chemins ISO et les IPs publiques VPN dans `Config.ps1` avant l'exécution.

## VMs du lab

| VM | OS | Rôle | Switch | RAM | vCPU | Disques |
|----|-----|------|--------|-----|------|---------|
| SRV-DC-PARIS | WinSrv 2019 GUI | DC principal (RWDC) | LAN-PARIS | 2-4 GB | 4 | 60 GB + 40 GB (D:) |
| SRV-RODC-NANTES | WinSrv 2019 Core | RODC | LAN-NANTES | 1-4 GB | 2 | 60 GB |
| FW-PARIS | OPNsense | Firewall/VPN Paris | LAN-PARIS + WAN | 512M-2 GB | 2 | 20 GB |
| FW-NANTES | OPNsense | Firewall/VPN Nantes | LAN-NANTES + WAN | 512M-2 GB | 2 | 20 GB |
| CL-PARIS | Windows 10 | Client Paris | LAN-PARIS | 1-4 GB | 2 | 60 GB |
| CL-NANTES | Windows 10 | Client Nantes (Ana Garcia) | LAN-NANTES | 1-4 GB | 2 | 60 GB |

## GPO déployées

| GPO | Description | Cible |
|-----|-------------|-------|
| `GPO-Restriction-Horaires` | Interdit la connexion 20h-6h | Tous sauf IT |
| `GPO-Blocage-USB` | Bloque les périphériques USB amovibles | Tous sauf `GG-IT-Service` |
| `GPO-Deploy-Flux` | Déploie f.lux automatiquement | Ana Garcia (Nantes) |

## Utilisateurs

| Nom | Login | Site | Service |
|-----|-------|------|---------|
| Paul Dupont | paul.dupont | Paris | IT (Admin réseau) |
| Marie Martin | marie.martin | Paris | Direction |
| Lucas Bernard | lucas.bernard | Paris | Commercial |
| Sophie Leroy | sophie.leroy | Paris | RH |
| Thomas Moreau | thomas.moreau | Paris | Comptabilité |
| Ana Garcia | ana.garcia | Nantes | Commercial |
| Julien Petit | julien.petit | Nantes | IT |
| Emma Roux | emma.roux | Nantes | Commercial |

## Principes de conception

- **Idempotent** : chaque script vérifie l'état avant d'agir (relançable sans effet de bord)
- **Modulaire** : 8 scripts indépendants exécutables séparément
- **Centralisé** : toute la configuration dans `Config.ps1`
- **Sécurisé** : aucun mot de passe en dur, collecte interactive via `Get-Credential`
- **Visuel** : sortie colorée (Vert=OK, Jaune=SKIP/WARN, Rouge=ERREUR, Cyan=INFO)
