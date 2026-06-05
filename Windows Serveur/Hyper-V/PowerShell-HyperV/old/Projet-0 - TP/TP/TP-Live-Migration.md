---
tags:
  - limayrac
  - windows
groupes:
  - Guillaume ADSUAR
  - Eric JALAO
Date: 2026-04-16
---


# TP – Live Migration Hyper-V

---
## Lab

## Objectif

Réaliser une migration à chaud (Live Migration) d'une machine virtuelle d'un hôte Hyper-V vers un autre, **sans interruption de service**, en utilisant l'infrastructure du lab.

---

## Schéma du lab

![[LimaLab.excalidraw|1000]]

```
Internet
   |
WAN DHCP / IP Box
   |
OPNsense VM – 192.168.100.254 (Firewall / NAT Gateway)
   |
Switch LAN – 192.168.100.0/24 (GW : 192.168.100.254)
   |
   ├── AD DS DNS 1 – 192.168.100.21 (Arabelle)
   ├── AD DS DNS 2 – 192.168.100.22 (Talon)
   ├── Hyper-V 1   – 192.168.100.1
   ├── Hyper-V 2   – 192.168.100.2
   └── Hyper-V 3   – 192.168.100.3
```

Chaque hôte Hyper-V dispose de :
- Un vSwitch LAN interne (ex. `G1-SWITCH-VM-LAN`)
- Un vSwitch WAN interne (ex. `G1-SWITCH-VM-WAN`)
- Des VMs : **DC1**, **DC2** (contrôleurs de domaine) et **CL1**, **CL2** (clients)

---

## Prérequis

- Les trois hôtes Hyper-V sont membres du domaine Active Directory.
- Les comptes utilisés ont les droits **Administrateur** sur les hôtes source et destination.
- Le stockage des VMs est partagé (SMB ou CSV) **OU** la migration avec copie du stockage est activée.
- Le rôle **Hyper-V** est installé sur Hyper-V 1, 2 et 3.

![[Pasted image 20260416112328.png]]

---

## Partie 1 – Activation de la Live Migration

### Sur chaque hôte Hyper-V (HV1, HV2, HV3)

1. Ouvrir le **Gestionnaire Hyper-V**.
2. Cliquer sur le nom de l'hôte → **Paramètres Hyper-V**.
3. Aller dans **Migration dynamique**.
4. Cocher **Activer les migrations dynamiques entrantes et sortantes**.
5. Vérifier que le réseau de migration correspond au **LAN 192.168.100.0/24**.
6. Choisir le type d'authentification : **Kerberos** (recommandé en domaine AD).
7. Cliquer sur **OK**.

> **Astuce** : via PowerShell (à exécuter sur chaque hôte) :


> ```powershell
> Enable-VMMigration
> Set-VMHost -VirtualMachineMigrationAuthenticationType Kerberos
> Set-VMHost -UseAnyNetworkForMigration $true
> ```

![[Pasted image 20260416112355.png]]

![[Pasted image 20260416112425.png]]

---

![[Pasted image 20260416112449.png]]
## Partie 2 – Réaliser une Live Migration

### Scénario : migrer une VM debian **test-live-migration** de **Hyper-V 1** vers **Hyper-V 2**

Une VM debian a été installé pour tester la live migration simple.
#### Via le Gestionnaire Hyper-V

1. Sur **HV1**, ouvrir le **Gestionnaire Hyper-V**.
2. Faire un clic droit sur la VM **test-live-migration** → **Déplacer**.
3. Sélectionner **Déplacer la machine virtuelle**.
4. Cliquer sur **Suivant**.
5. Dans le champ **Nom de l'ordinateur de destination**, saisir : `192.168.100.2` (ou le nom DNS de HV2).
6. Choisir l'option **Déplacer les données de la machine virtuelle vers un emplacement unique**.
7. Indiquer le chemin de destination (ex. `C:\VMs\G1-CL1`).
8. Cliquer sur **Suivant** puis **Terminer**.
9. Observer la progression dans la colonne **État** : la VM passe en `Migration en cours` puis revient à `En cours d'exécution` sur HV2.

#### Via PowerShell

```powershell
Move-VM -Name "G1-CL1" `
        -DestinationHost "192.168.100.2" `
        -DestinationStoragePath "C:\VMs\G1-CL1"
```

---

## Partie 3 – Vérification

1. **Depuis HV2**, ouvrir le Gestionnaire Hyper-V et confirmer que **G1-CL1** est bien listée et en état `En cours d'exécution`.
2. **Depuis HV1**, vérifier que **G1-CL1** n'apparaît plus.
3. **Depuis la VM G1-CL1** (console ou RDP), vérifier :
   - La connectivité réseau : `ping 192.168.100.254`
   - La résolution DNS : `nslookup arabelle.votredomaine.local`
4. Vérifier dans les **journaux d'événements** de HV1 et HV2 (`Eventvwr.msc` → Applications et services → Microsoft → Windows → Hyper-V-Worker) qu'aucune erreur n'est remontée.

---

## Partie 4 – (Bonus) Retour arrière

Migrer la VM **G1-CL1** de **Hyper-V 2** vers **Hyper-V 1** via PowerShell :

```powershell
Move-VM -Name "G1-CL1" `
        -DestinationHost "192.168.100.1" `
        -DestinationStoragePath "C:\VMs\G1-CL1"
```

---

## Compte-rendu à remettre

| # | Question |
|---|----------|
| 1 | Faites une capture d'écran montrant la migration en cours (état `Migration en cours`). |
| 2 | Faites une capture d'écran de la VM sur HV2 après migration (état `En cours d'exécution`). |
| 3 | Faites une capture d'écran du résultat du `ping` depuis la VM migrée. |
| 4 | Quel protocole d'authentification avez-vous utilisé et pourquoi ? |


![[Pasted image 20260416112618.png]]



---

## Ressources

- [Microsoft Docs – Live Migration Overview](https://learn.microsoft.com/fr-fr/windows-server/virtualization/hyper-v/manage/live-migration-overview)
- [Set-VMHost (PowerShell)](https://learn.microsoft.com/fr-fr/powershell/module/hyper-v/set-vmhost)
- [Move-VM (PowerShell)](https://learn.microsoft.com/fr-fr/powershell/module/hyper-v/move-vm)
