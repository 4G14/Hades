# 05 — RSAT / Administration distante

Installation des **outils d'administration de serveur distant (RSAT)** sur un poste Windows 10/11 et activation de la **gestion distante PowerShell (WinRM)** pour piloter les serveurs du lab.

> Issu de la note de cours *RSAT* (Limayrac).

---

## Structure

```
05-RSAT-Admin/
├── Config.ps1          # Liste des capacités RSAT + TrustedHosts
├── Deploy-All.ps1      # Point d'entrée — RSAT + RemoteAdmin
└── scripts/
    ├── 01_Install-RSAT.ps1        # Add-WindowsCapability (RSAT)
    └── 02_Enable-RemoteAdmin.ps1  # Enable-PSRemoting + TrustedHosts
```

> Scripts exécutés **localement** sur le poste d'administration.

---

## Utilisation

```powershell
.\Deploy-All.ps1                 # Tout : RSAT + admin distante
.\Deploy-All.ps1 -Step RSAT      # Installe seulement les outils RSAT
.\Deploy-All.ps1 -Step RemoteAdmin  # Active seulement WinRM + TrustedHosts
```

---

## Outils RSAT installés (`Config.ps1`)

| Capacité | Console |
|----------|---------|
| `Rsat.ActiveDirectory.DS-LDS.Tools` | `dsa.msc` (Utilisateurs et ordinateurs AD) |
| `Rsat.Dns.Tools` | `dnsmgmt.msc` |
| `Rsat.DHCP.Tools` | `dhcpmgmt.msc` |
| `Rsat.GroupPolicy.Management.Tools` | `gpmc.msc` |
| `Rsat.ServerManager.Tools` | Gestionnaire de serveur |

---

## Administration distante

Après `-Step RemoteAdmin`, WinRM est actif et les hôtes du lab sont déclarés en `TrustedHosts` :

```powershell
Enter-PSSession -ComputerName 10.31.2.11 -Credential (Get-Credential)
Invoke-Command  -ComputerName 10.31.2.11 -ScriptBlock { Get-Service }
```

---

## Idempotence

- `01` ignore une capacité RSAT déjà installée.
- `02` réécrit la liste TrustedHosts (valeur déterministe, relançable).
