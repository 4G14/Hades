# 02 — DHCP

Installation du rôle **DHCP**, autorisation dans Active Directory et création d'une étendue IPv4 avec exclusion, passerelle et options DNS/domaine.

> Issu des notes de cours *Installation DHCP* (Groupe 2 — `g2-kahn.local`).

---

## Structure

```
02-DHCP/
├── Config.ps1          # Étendue, DNS, domaine
├── Deploy-All.ps1      # Point d'entrée — Install + Scope + Verify
└── scripts/
    ├── 01_Install-DHCP.ps1   # Rôle + groupes sécurité + autorisation AD
    ├── 02_Create-Scope.ps1   # Étendue + exclusion + options 003/006/015
    └── 03_Verify.ps1         # État serveur, étendues, statistiques
```

> Scripts exécutés **localement** sur le serveur DHCP (joint au domaine).

---

## Utilisation

```powershell
.\Deploy-All.ps1                 # Tout : install + étendue + vérif
.\Deploy-All.ps1 -Step Install   # Rôle DHCP + autorisation AD
.\Deploy-All.ps1 -Step Scope     # Création de l'étendue uniquement
.\Deploy-All.ps1 -Step Verify    # Vérifications
```

---

## Étendue déployée (`Config.ps1`)

| Paramètre | Valeur |
|-----------|--------|
| Nom | `Plage test` |
| Réseau (ScopeId) | `10.31.2.0 / 255.255.255.0` |
| Plage | `10.31.2.100` → `10.31.2.200` |
| Exclusion | `10.31.2.195` → `10.31.2.200` |
| Passerelle (003) | `10.31.2.1` |
| DNS (006) | `10.31.2.11`, `10.31.2.12` |
| Domaine (015) | `g2-kahn.local` |

> Pour désactiver l'exclusion, mettre `ExclusionStart`/`ExclusionEnd` à `$null` dans `Config.ps1`.

---

## Idempotence

- `01` ne réinstalle pas le rôle et ne ré-autorise pas un serveur déjà présent dans AD.
- `02` supprime puis recrée l'étendue (relançable proprement).
