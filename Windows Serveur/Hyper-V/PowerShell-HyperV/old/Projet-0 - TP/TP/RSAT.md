---
description: Outils d’administration de serveur distant
type: Document
---
_Remote Server Administration Tools (RSAT)_
# Ressources
[How to Install or Uninstall RSAT in Windows 11 - Microsoft Community Hub](https://techcommunity.microsoft.com/t5/windows-11/how-to-install-or-uninstall-rsat-in-windows-11/m-p/3273590)
# Note

Permet de gérer les serveurs Windows à distance directement avec PowerShell dans un domaine.
## Installation avec PowerShell

```powershell
Add-WindowsCapability -Online -Name Rsat.ActiveDirectory.DS-LDS.Tools
```

## Gérer Utilisateur et ordinateur

```
dsa.msc
```

