# 03 — NPS / RADIUS / VPN

Mise en place d'un VPN d'accès distant authentifié par **NPS (RADIUS)** :
installation NPS, déclaration du client RADIUS, installation RRAS sur le routeur,
puis migration du VPN **PPTP → L2TP/IPsec**.

> Issu des TP *Installation NPS*, *Installation RRAS* et *TP-NPS-RADIUS* (A. Datum / Limayrac).

---

## Architecture

```
  Client VPN (G2-CL1)
        │  L2TP/IPsec (UDP 500/4500/1701)
        ▼
   RTR (G2-KAHN-RTR)            NPS / RADIUS (G2-DC1)
   RRAS — VPN/NAT      ──────►  10.31.2.11
   LAN 10.31.2.254     RADIUS   (authentification centralisée)
```

---

## Structure

```
03-NPS-RADIUS-VPN/
├── Config.ps1          # IP NPS, secret RADIUS, RTR, PSK L2TP, ports
├── Deploy-All.ps1      # Dispatch par étape (selon le serveur)
└── scripts/
    ├── 01_Install-NPS.ps1        # Rôle NPS + service IAS + enregistrement AD
    ├── 02_Add-RadiusClient.ps1   # Déclare le RTR comme client RADIUS
    ├── 03_Install-RRAS.ps1       # Rôles Remote Access / VPN / Routing
    └── 04_Migrate-L2TP.ps1       # PSK IPsec + ports pare-feu + reboot RRAS
```

> Scripts exécutés **localement**. NPS sur le serveur NPS, RRAS/L2TP sur le RTR.

---

## Ordre d'exécution

| # | Étape | Serveur | Commande |
|---|-------|---------|----------|
| 1 | Rôle NPS | NPS (G2-DC1) | `.\Deploy-All.ps1 -Step NPS` |
| 2 | Client RADIUS | NPS (G2-DC1) | `.\Deploy-All.ps1 -Step RadiusClient` |
| 3 | Rôles RRAS | RTR | `.\Deploy-All.ps1 -Step RRAS` |
| — | *Assistant VPN/RADIUS* | RTR | *via `rrasmgmt.msc`* |
| 4 | Migration L2TP/IPsec | RTR | `.\Deploy-All.ps1 -Step L2TP` |

> Les étapes consoles (stratégie réseau NPS, assistant « Configurer et activer RRAS »,
> désactivation finale de PPTP) ne sont pas scriptables proprement et sont détaillées
> dans `docs/Procedure-Evaluation-AYNE-G2.md` et les notes du TP.

---

## Configuration (`Config.ps1`)

| Paramètre | Valeur |
|-----------|--------|
| Serveur NPS | `10.31.2.11` |
| Secret RADIUS | `Pa$$w0rd` *(à changer)* |
| RTR LAN | `10.31.2.254` |
| Pool VPN | `172.16.0.100` → `172.16.0.110` |
| PSK L2TP/IPsec | `Pa$$w0rd` *(à changer)* |
| Ports ouverts | UDP 500 (IKE), 4500 (NAT-T), 1701 (L2TP) |

> ⚠️ Les secrets sont des valeurs de **lab**. En production, remplacez-les et ne les versionnez pas.

---

## Idempotence

- `01` ne réinstalle pas NPS s'il est présent.
- `02` ne recrée pas un client RADIUS existant.
- `03` n'installe que les rôles manquants.
- `04` ne recrée pas une règle pare-feu déjà présente.
