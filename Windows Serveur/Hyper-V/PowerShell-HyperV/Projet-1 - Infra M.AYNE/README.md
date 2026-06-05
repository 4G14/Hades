# PowerShell-HyperV — Orchestrateur Full PowerShell

Déploiement automatisé d'une infrastructure Hyper-V en **PowerShell 5.1 pur**, sans dépendance externe. Conçu pour le TP Evaluation AYNE — ESI 1 2025-2026, Groupe 2.

---

## Architecture

```
PowerShell-HyperV/
├── Config.ps1          # Variables centralisées (hôte, réseau, domaine, chemins)
├── Deploy-All.ps1      # Orchestrateur principal — point d'entrée unique
├── data/
│   ├── Switches.csv    # Définition des switches virtuels à créer
│   └── VMs_G2.csv      # Définition des VM à créer
└── scripts/
    ├── 01_Create-Switches.ps1   # Création des switches depuis Switches.csv
    ├── 02_Create-VMs.ps1        # Création des VM depuis VMs_G2.csv
    ├── 03_Reconnect-NICs.ps1    # Reconnexion des cartes réseau
    └── 04_Join-Domain.ps1       # Jonction au domaine G2-KAHN.local
```

> **Switches et VM sont tous deux définis en CSV** dans `data/` — `01` et `02` lisent
> leur source respective, et `Config.ps1` ne fait que pointer vers ces fichiers (plus
> aucune définition de switch en dur).

---

## Utilisation

### Mode 1 — Exécution directe sur HYPERV1 ✅ (recommandé pour le TP)

La façon la plus simple : copier le dossier `scripts/` et le dossier `data/` sur HYPERV1, puis exécuter chaque script dans une console PowerShell **en tant qu'Administrateur**.

```powershell
# Sur HYPERV1 — ouvrir PowerShell en Administrateur, puis :

# Étape 1 — Switches virtuels (le CSV doit être dans C:\HYPER-V\)
Copy-Item .\data\Switches.csv C:\HYPER-V\
.\scripts\01_Create-Switches.ps1 -CsvPath C:\HYPER-V\Switches.csv

# Étape 2 — Création des VM (le CSV doit être dans C:\HYPER-V\)
Copy-Item .\data\VMs_G2.csv C:\HYPER-V\
.\scripts\02_Create-VMs.ps1

# Étape 3 — Reconnexion des NIC
.\scripts\03_Reconnect-NICs.ps1

# Étape 4 — Jonction domaine (à exécuter sur chaque nouvelle VM après install OS)
.\scripts\04_Join-Domain.ps1
```

> Aucun prérequis réseau, aucune configuration WinRM — c'est l'approche utilisée pour le TP.

---

### Mode 2 — Orchestration à distance via Deploy-All.ps1

Pour piloter HYPERV1 **depuis un autre poste Windows** sans s'y connecter manuellement. Nécessite WinRM activé sur HYPERV1.

#### Prérequis (une seule fois sur HYPERV1)

```powershell
# Sur HYPERV1, en tant qu'Administrateur
Enable-PSRemoting -Force
Set-Item WSMan:\localhost\Client\TrustedHosts -Value "*" -Force
```

#### Lancement depuis le poste de contrôle

```powershell
.\Deploy-All.ps1                        # Toutes les étapes
.\Deploy-All.ps1 -Step Switches         # Étape 1 seulement
.\Deploy-All.ps1 -Step VMs              # Étape 2 seulement
.\Deploy-All.ps1 -Step Network          # Étape 3 seulement
.\Deploy-All.ps1 -Step DomainJoin       # Étape 4 seulement
```

> L'étape **DomainJoin** ne peut être lancée qu'après l'installation de Windows Server 2022 sur KAHN-G2-SRV1 et KAHN-G2-RTR.

#### Fonctionnement interne

`Deploy-All.ps1` ouvre une session PSRemoting persistante (`New-PSSession`) vers HYPERV1, copie les scripts via `Copy-Item -ToSession`, puis les exécute via `Invoke-Command`.

```
Poste de contrôle
      │
      │  New-PSSession (WinRM)
      ▼
   HYPERV1 (192.168.100.2)
      │  Invoke-Command → 01_Create-Switches.ps1
      │  Invoke-Command → 02_Create-VMs.ps1
      │  Invoke-Command → 03_Reconnect-NICs.ps1
      │
      │  New-PSSession (WinRM) — après install OS
      ▼
   KAHN-G2-SRV1 / KAHN-G2-RTR
         Invoke-Command → 04_Join-Domain.ps1
```

---

## Infrastructure déployée

### Switches virtuels

| Nom            | Type     | Carte physique |
| -------------- | -------- | -------------- |
| SWITCH-LAN-VM2 | Private  | —              |
| SWITCH-WAN     | External | LAN-VM         |

### VM créées

| Nom          | Rôle            | vCPU | RAM           | LAN1           | LAN2       | IP             |
| ------------ | --------------- | ---- | ------------- | -------------- | ---------- | -------------- |
| KAHN-G2-SRV1 | IIS             | 4    | 2→4 GB        | SWITCH-LAN-VM2 | —          | 10.31.2.33/24  |
| KAHN-G2-RTR  | NAT Router /VPN | 2    | 512 MB→4 GB   | SWITCH-LAN-VM2 | SWITCH-WAN | 10.31.2.254/24 |

### VM existantes reconfigurées

G2-CL1, G2-DC1, G2-DC2 → reconnectées sur **SWITCH-LAN-VM2**

---

## Idempotence

Chaque script vérifie l'état avant d'agir — relancer le déploiement ne crée pas de doublons :

```powershell
# Exemple dans 01_Create-Switches.ps1
if (Get-VMSwitch -Name $Name -ErrorAction SilentlyContinue) {
    Write-Host "[SKIP] '$Name' existe déjà."
    return
}
```

---

## Différences avec Ansible

| Concept Ansible       | Équivalent PowerShell            |
| --------------------- | -------------------------------- |
| `site.yml`            | `Deploy-All.ps1`                 |
| `group_vars/`         | `Config.ps1`                     |
| `inventory/hosts.yml` | Variables dans `Config.ps1`      |
| `win_copy`            | `Copy-Item -ToSession`           |
| `win_shell`           | `Invoke-Command`                 |
| Connexion WinRM       | `New-PSSession`                  |
| Idempotence auto      | Vérifications manuelles `if/Get` |
