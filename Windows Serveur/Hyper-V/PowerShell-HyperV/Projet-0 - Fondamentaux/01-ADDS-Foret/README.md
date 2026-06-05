# 01 — ADDS + Forêt

Installation d'Active Directory Domain Services : création de la forêt **g2-kahn.local** sur `G2-DC1` puis ajout d'un second contrôleur `G2-DC2` pour la résilience.

> Issu des notes de cours *Exercice — Installer DC + Forêt* (Limayrac, M. Ayné).

---

## Structure

```
01-ADDS-Foret/
├── Config.ps1          # Domaine, chemins AD, IP des DC
├── Deploy-All.ps1      # Point d'entrée — dispatch par étape
└── scripts/
    ├── 01_Set-IPv4.ps1            # Adressage IPv4 statique + DNS
    ├── 02_Install-Forest-DC1.ps1 # Rôle AD DS + Install-ADDSForest
    ├── 03_Add-DC2.ps1            # Jonction domaine + DC supplémentaire
    └── 04_Verify.ps1            # Get-ADDomainController + repadmin
```

> **Note** : contrairement à Projet-1/2, ces scripts s'exécutent **localement sur chaque DC** (pas de WinRM). `Deploy-All.ps1` est lancé sur le serveur concerné.

---

## Ordre d'exécution

| # | Étape | Serveur | Commande |
|---|-------|---------|----------|
| 1 | IP statique DC1 | G2-DC1 | `.\Deploy-All.ps1 -Step IPv4-DC1` |
| 2 | Forêt + 1er DC | G2-DC1 | `.\Deploy-All.ps1 -Step Forest` *(reboot)* |
| 3 | IP statique DC2 | G2-DC2 | `.\Deploy-All.ps1 -Step IPv4-DC2` |
| 4 | 2e DC | G2-DC2 | `.\Deploy-All.ps1 -Step DC2` *(reboot)* |
| 5 | Vérification | G2-DC1 | `.\Deploy-All.ps1 -Step Verify` |

---

## Configuration (`Config.ps1`)

| Paramètre | Valeur |
|-----------|--------|
| Domaine | `g2-kahn.local` (NetBIOS `G2-KAHN`) |
| Niveaux forêt/domaine | `WinThreshold` (WinSrv 2016+) |
| G2-DC1 | `10.31.2.11/24` |
| G2-DC2 | `10.31.2.12/24` (DNS → DC1) |
| Base AD / Logs | `C:\Windows\NTDS` |
| SYSVOL | `C:\Windows\SYSVOL` |

> Le mot de passe **DSRM** et les identifiants du domaine sont demandés interactivement (jamais en dur).

---

## Idempotence

- `02` vérifie via `Get-ADDomain` qu'aucune forêt n'existe avant de promouvoir.
- `03` vérifie via `Get-ADDomainController` que le serveur n'est pas déjà DC.
- `01` ne recrée pas une IP déjà présente.
