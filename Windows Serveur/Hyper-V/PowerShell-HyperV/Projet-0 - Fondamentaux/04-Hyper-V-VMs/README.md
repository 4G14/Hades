# 04 — Hyper-V / VMs

Provisionnement Hyper-V de base : création de **switches virtuels**, création de **VM depuis un CSV**, **clonage** de VM et **Live Migration** à chaud entre hôtes.

> Issu des notes *Créer une VM sur HyperV*, *OneNote PowerShell Ayne* (clonage) et du *TP Live Migration* (Limayrac).

---

## Structure

```
04-Hyper-V-VMs/
├── Config.ps1          # Chemins, ISO, switches, clone, migration
├── Deploy-All.ps1      # Point d'entrée — dispatch par étape
├── data/
│   └── VMs.csv         # Définition des VM à créer
└── scripts/
    ├── 01_Create-Switches.ps1  # Switches virtuels (idempotent)
    ├── 02_Create-VMs.ps1       # Création des VM depuis le CSV
    ├── 02b_Clone-VM.ps1        # Clonage d'une VM existante
    └── 03_Live-Migration.ps1   # Activation + migration à chaud
```

> Scripts exécutés **localement** sur l'hôte Hyper-V.

---

## Utilisation

```powershell
.\Deploy-All.ps1 -Step Switches   # Crée les switches
.\Deploy-All.ps1 -Step VMs        # Crée les VM du CSV
.\Deploy-All.ps1 -Step All        # Switches + VMs
.\Deploy-All.ps1 -Step Clone      # Clone SourceVM -> NewVM (Config.ps1)
.\Deploy-All.ps1 -Step Migrate    # Live Migration vers l'hôte cible
```

---

## Format du CSV (`data/VMs.csv`)

| Colonne | Exemple | Rôle |
|---------|---------|------|
| `VMName` | `G2-RTR1` | Nom de la VM |
| `Generation` | `2` | Génération Hyper-V |
| `ProcessorCount` | `2` | vCPU |
| `MemoryStartupBytes` | `2GB` | RAM de démarrage |
| `MemoryMinimumBytes` / `MemoryMaximumBytes` | `512MB` / `4GB` | RAM dynamique |
| `VHDSizeBytes` | `127GB` | Taille du disque |
| `SwitchLAN1` | `SWITCH-VM-LAN` | 1re carte (renommée LAN1) |
| `SwitchLAN2` | `SWITCH-VM-WAN` | 2e carte (optionnel, LAN2) |
| `VMPath` | `C:\HYPERV` | Dossier racine |

> Les suffixes `MB`/`GB` sont convertis en octets par le script (`ConvertTo-Bytes`).

---

## Configuration (`Config.ps1`)

| Paramètre | Valeur |
|-----------|--------|
| Racine VM | `C:\HYPERV` |
| ISO | `...windows_server_2022...iso` |
| Switches | `SWITCH-VM-LAN` (Private), `SWITCH-VM-WAN` (External → `LAN-VM`) |
| Clone | `G2-DC1` → `G2-DC2` |
| Migration | `test-live-migration` → `192.168.100.2`, auth `Kerberos` |

---

## Idempotence

- `01` ne recrée pas un switch existant.
- `02` ignore une VM déjà présente.
- `02b` n'écrase pas une VM cible existante.
- `03 -EnableOnly` active la migration sans déplacer (utile sur chaque hôte au préalable).
