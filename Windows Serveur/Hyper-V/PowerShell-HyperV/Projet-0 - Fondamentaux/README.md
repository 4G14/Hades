# Projet-0 — Fondamentaux Windows Server

Reprise **structurée et scriptée** de l'ensemble des éléments de cours Windows Server vus à Limayrac (M. Ayné), réorganisés selon le même workflow que `Projet-1 - Infra M.AYNE` et `Projet-2 - VPN-RODC`.

Chaque sujet du cours devient un **sous-projet thématique** autonome, avec :
`Config.ps1` (variables centralisées), `Deploy-All.ps1` (orchestrateur `-Step`),
`scripts/` (étapes numérotées, idempotentes, à sortie colorée) et un `README.md`.

> Les sources brutes d'origine (notes, énoncés, OneNote, captures) sont archivées dans
> `../old/Projet-0 - TP/` — rien n'a été supprimé.

---

## Sous-projets

| # | Dossier | Sujet | Source de cours |
|---|---------|-------|-----------------|
| 01 | [`01-ADDS-Foret`](01-ADDS-Foret/) | Forêt AD DS + 2 contrôleurs de domaine | *Exercice — Installer DC + Forêt* |
| 02 | [`02-DHCP`](02-DHCP/) | Rôle DHCP + autorisation AD + étendue | *Installation DHCP* |
| 03 | [`03-NPS-RADIUS-VPN`](03-NPS-RADIUS-VPN/) | NPS/RADIUS + RRAS + VPN PPTP→L2TP | *NPS*, *RRAS*, *TP-NPS-RADIUS* |
| 04 | [`04-Hyper-V-VMs`](04-Hyper-V-VMs/) | Switches, VM par CSV, clonage, Live Migration | *Créer une VM*, *Clonage*, *TP Live Migration* |
| 05 | [`05-RSAT-Admin`](05-RSAT-Admin/) | Outils RSAT + administration distante WinRM | *RSAT* |

---

## Convention commune

Tous les sous-projets suivent la même mécanique :

```
<sous-projet>/
├── Config.ps1          # Toutes les variables (jamais de secret en dur)
├── Deploy-All.ps1      # Point d'entrée — param -Step
├── data/               # CSV de données (si pertinent)
└── scripts/            # 01_..NN_ — étapes idempotentes, sortie colorée
```

- **Idempotent** : chaque script vérifie l'état avant d'agir (relançable sans doublon).
- **Centralisé** : toute la configuration dans `Config.ps1`.
- **Sécurisé** : mots de passe / DSRM collectés via `Get-Credential` ou `Read-Host -AsSecureString`.
- **Visuel** : `[OK]` vert, `[SKIP]`/`[WARN]` jaune, erreurs rouge, info cyan.

> ⚠️ Contrairement à Projet-1/2 (orchestrés à distance via WinRM depuis un poste de
> contrôle), les scripts de Projet-0 s'exécutent **localement sur le serveur concerné** —
> c'est l'approche TP utilisée en cours. Le tableau « Ordre d'exécution » de chaque
> sous-projet précise le serveur cible.

---

## Documentation et annexes

Le dossier [`docs/`](docs/) regroupe les supports non scriptés :

| Fichier | Contenu |
|---------|---------|
| `LimaLab.excalidraw.md` | Schéma du lab Limayrac (Excalidraw) |
| `Enonce-Evaluation-AYNE.md` | Énoncé du TP noté d'évaluation |
| `Procedure-Evaluation-AYNE-G2.md` | Procédure rédigée pour l'évaluation (G2) |
| `docs-Windows-Server.md` | Notes générales du cours |

> L'évaluation AYNE elle-même (switches + VM par CSV + reconnexion NIC + jonction
> domaine) a été industrialisée dans `../Projet-1 - Infra M.AYNE`. Projet-0 en conserve
> les fondamentaux par brique réutilisable.
