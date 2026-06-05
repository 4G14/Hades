# TP – Installation et Configuration du Network Policy Server (NPS)

## Contexte

A. Datum est une entreprise internationale d'ingénierie. Elle déploie une solution d'accès distant pour l'ensemble de ses employés via plusieurs serveurs VPN. Vous êtes chargé de mettre en place le service **NPS (Network Policy Server)** en tant que serveur **RADIUS** pour centraliser l'authentification des connexions VPN.

![[LimaLab.excalidraw|1000]]


---

## Objectifs

- Installer et configurer NPS pour le support RADIUS.
- Configurer et tester un client RADIUS.

---

## Environnement

| Machine      | IP(s)                                     | Rôle                                     |
| ------------ | ----------------------------------------- | ---------------------------------------- |
| **Arabelle** | 192.168.100.21                            | Contrôleur de domaine                    |
| **RTR**      | LAN : `192.168.102.1` / WAN : `10.31.2.1` | Serveur VPN / Client RADIUS (VM sur HV2) |
| **G1-CL1**   | réseau G1-SWITCH-VM-LAN                   | Poste client (test VPN, VM sur HV1)      |

**Réseau technique principal** : `192.168.100.0/24` — **Passerelle** : `192.168.100.254` (OPNsense, sur Canardo HV4 via Freebox limayrac)

**Réseau VM WAN HV2** : `192.168.102.0/24`

---

## Exercice 1 – Installation et Configuration de NPS

### Tâche 1 – Installer le rôle NPS
#### Instructions UI

1. Sur G2-DC1 (10.31.2.11), ouvrir le **Gestionnaire de serveur**.
2. Cliquer sur **Gérer** → **Ajouter des rôles et fonctionnalités**.
3. Sélectionner le rôle **Services de stratégie et d'accès réseau (NPS)** et terminer l'installation avec les valeurs par défaut.
4. Une fois installé, ouvrir la console **Serveur NPS**.
5. Faire un clic droit sur **NPS (Local)** → **Inscrire le serveur dans Active Directory** → confirmer.

ou

#### Script

```powershell
# ==========================================
# Installation NPS + Enregistrement dans ADDS
# À exécuter en PowerShell "Exécuter en tant qu'administrateur"
# Compte requis : administrateur local + droits d'enregistrement dans AD
# ==========================================

$ErrorActionPreference = "Stop"

Write-Host "=== Vérification des prérequis ===" -ForegroundColor Cyan

# Vérifie si le serveur est joint au domaine
$cs = Get-CimInstance Win32_ComputerSystem
if (-not $cs.PartOfDomain) {
    throw "Ce serveur n'est pas joint à un domaine Active Directory."
}

Write-Host "Serveur joint au domaine : $($cs.Domain)" -ForegroundColor Green

Write-Host "=== Installation du rôle NPS ===" -ForegroundColor Cyan

# Installe Network Policy and Access Services + outils d'administration
$install = Install-WindowsFeature -Name NPAS -IncludeManagementTools

if (-not $install.Success) {
    throw "L'installation du rôle NPAS/NPS a échoué."
}

Write-Host "Rôle NPS installé avec succès." -ForegroundColor Green

# Un redémarrage est requis après l'installation du rôle NPAS
if ($install.RestartNeeded -eq "Yes") {
    Write-Host "REDÉMARRAGE REQUIS. Relancez ce script après le redémarrage du serveur." -ForegroundColor Yellow
    exit 0
}

Write-Host "=== Démarrage et configuration du service NPS ===" -ForegroundColor Cyan

# Le service NPS s'appelle 'IAS' en interne (héritage historique)
$svc = Get-Service -Name IAS -ErrorAction SilentlyContinue
if (-not $svc) {
    throw "Le service NPS (IAS) est introuvable. Vérifiez que le serveur a bien été redémarré après l'installation du rôle."
}

Set-Service -Name IAS -StartupType Automatic
Start-Service -Name IAS

Write-Host "Service NPS démarré et mis en automatique." -ForegroundColor Green

Write-Host "=== Enregistrement du serveur NPS dans Active Directory ===" -ForegroundColor Cyan

# Enregistrement dans le domaine AD du serveur
netsh nps add registeredserver

if ($LASTEXITCODE -ne 0) {
    throw "L'enregistrement du serveur NPS dans Active Directory a échoué."
}

Write-Host "Serveur NPS enregistré dans Active Directory avec succès." -ForegroundColor Green
Write-Host "=== Terminé ===" -ForegroundColor Cyan
```


---

### Tâche 2 – Configurer les modèles NPS

#### Modèle Secret partagé

1. Dans la console NPS, développer **Modèles de gestion** → **Secrets partagés**.
2. Clic droit → **Nouveau**.
3. Renseigner :
   - **Nom** : `Kahn Secret`
   - **Secret partagé** : `Pa$$w0rd`
4. Cliquer sur **OK**.

#### Modèle Client RADIUS

1. Développer **Modèles de gestion** → **Clients RADIUS**.
2. Clic droit → **Nouveau**.
3. Renseigner :
   - **Nom convivial** : `RTR`
   - **Adresse (IP ou DNS)** : `192.168.102.1` (IP LAN du RTR)
   - **Secret partagé** : sélectionner le modèle `Adatum Secret`
4. Cliquer sur **OK**.

---

### Tâche 3 – Configurer la comptabilité RADIUS

1. Dans la console NPS, cliquer sur **Comptabilité**.
2. Cliquer sur **Configurer la comptabilité** pour lancer l'assistant.
3. Choisir **Enregistrer dans un fichier texte sur l'ordinateur local**.
4. Terminer l'assistant avec les valeurs par défaut.

> **Résultat attendu** : NPS est installé, inscrit dans AD, et la journalisation des authentifications est activée.

---

## Exercice 2 – Configuration et Test du Client RADIUS

### Tâche 1 – Créer le Client RADIUS

1. Dans la console NPS, aller dans **Clients et serveurs RADIUS** → **Clients RADIUS**.
2. Clic droit → **Nouveau**.
3. Cocher **Sélectionner un modèle existant** et choisir `RTR`.
4. Cliquer sur **OK**.

---

### Tâche 2 – Configurer le RTR en serveur VPN

1. Basculer sur la VM **RTR** (sur HV2), connecté.
2. Ouvrir **Routage et accès distant**.
3. Clic droit sur le serveur → **Désactiver le routage et l'accès distant** → confirmer.
4. Clic droit → **Configurer et activer le routage et l'accès distant**.
5. Choisir **Accès VPN (Virtual Private Network)**, puis configurer :
   - **Interface publique** : `G2-SWITCH-VM-WAN` (IP : `10.31.2.1`)
   - **Pool d'adresses VPN** : `172.16.0.100` → `172.16.0.110`
   - **Authentification** : `Oui, configurer ce serveur pour utiliser un serveur RADIUS`
   - **Serveur RADIUS principal** : `192.168.100.21` (Arabelle)
   - **Secret** : `Pa$$w0rd`
6. Terminer l'assistant. Le service VPN démarre.

---

### Tâche 3 – Créer la stratégie réseau

1. Revenir sur NPS.
2. Développer **Stratégies** → **Stratégies réseau**.
3. **Désactiver** les deux stratégies existantes (clic droit → **Désactiver**).
4. Clic droit → **Nouveau** et configurer :


| Paramètre                      | Valeur                                           |
| ------------------------------ | ------------------------------------------------ |
| Nom de la stratégie            | `Adatum VPN Policy`                              |
| Type de serveur d'accès réseau | `Serveur d'accès distant (VPN-Accès à distance)` |
| Condition                      | `Type de port NAS` = `Virtuel (VPN)`             |
| Permission                     | `Accès accordé`                                  |
| Méthodes d'authentification    | Valeurs par défaut                               |
| Contraintes                    | Valeurs par défaut                               |
| Paramètres                     | Valeurs par défaut                               |

5. Terminer l'assistant.

---

### Tâche 4 – Tester la connexion VPN depuis G1-CL1

1. Sur **G1-CL2* (VM sur Hyper-V 1), se connecter en `Adatum\Administrator`.
2. Aller dans **Paramètres réseau** → **VPN** → **Ajouter une connexion VPN**.
3. Configurer la connexion :
   - **Adresse Internet** : `192.168.102.1` (interface WAN du RTR)
   - **Nom de destination** : `G2-KAHN VPN`
   - **Autoriser d'autres personnes à utiliser cette connexion** : oui
4. Une fois créée, ouvrir les **propriétés** de la connexion → onglet **Sécurité** :
   - **Type de VPN** : `Point à Point (PPTP)`
   - **Authentification** : `MS-CHAP v2`
5. Se connecter avec :
   - **Utilisateur** : 
   - **Mot de passe** : `Pa$$w0rd`
6. Vérifier que la connexion s'établit correctement.

> **Résultat attendu** : La connexion VPN est établie via le RTR (10.31.2.1). L'authentification transite par NPS/RADIUS sur (192.168.100.21).

![[Pasted image 20260416164323.png]]

---

## Remise à l'état initial

1. Ouvrir **Hyper-V Manager** sur l'hôte physique.
2. Pour chaque VM (`G1-CL1`, `RTR`) sur les hôtes HV1/HV2 : clic droit → **Rétablir** → confirmer.

---

## Questions de réflexion

1. **Qu'est-ce qu'un proxy RADIUS et quel est son rôle ?**

   > *(Répondre ici)*

2. **Qu'est-ce qu'un client RADIUS ? Donner deux exemples.**

   > *(Répondre ici)*

---



## Ressources

- [Microsoft Docs – Network Policy Server](https://learn.microsoft.com/fr-fr/windows-server/networking/technologies/nps/nps-top)
- [Microsoft Docs – Configurer NPS comme serveur RADIUS](https://learn.microsoft.com/fr-fr/windows-server/networking/technologies/nps/nps-radius-clients-configure)


# 10.26.2026

# **TP – Migration du VPN PPTP vers L2TP/IPsec avec NPS**

## **Contexte**

A. Datum souhaite renforcer la sécurité de son infrastructure VPN.  
Le protocole **PPTP** étant obsolète et vulnérable, il doit être remplacé par **L2TP/IPsec** tout en conservant l’authentification centralisée via **NPS/RADIUS**.

L’objectif est de modifier le serveur VPN RTR afin qu’il utilise désormais **L2TP/IPsec** au lieu de PPTP.

---

# **Exercice 3 – Migration du VPN PPTP vers L2TP/IPsec**

---

# **Tâche 1 – Configurer une clé pré-partagée IPsec sur RTR**

![[Pasted image 20260526100454.png]]![[Pasted image 20260526100603.png]]

## **Instructions UI**

1. Sur la VM **RTR**, ouvrir :
    - **Routage et accès distant**
2. Faire un clic droit sur le serveur :
    - **Propriétés**
3. Aller dans l’onglet :
    - **Sécurité**
4. Dans :
    
    - **Fournisseur d’authentification**  
        vérifier que :
    - **Authentification RADIUS** est configurée.
5. Dans la section :
    
    - **Méthodes d’authentification**  
        laisser les valeurs par défaut.
6. Dans :
    - **Protocoles VPN**  
        vérifier que :
    - **L2TP** est coché
    - **PPTP** peut rester activé temporairement durant la migration
7. Cliquer sur :
    - **Autoriser une stratégie IPSec personnalisée pour la connexion L2TP**
8. Entrer la clé pré-partagée suivante :

```
Pa$$w0rd
```

9. Cliquer sur :
    - **OK**
10. Redémarrer le service RRAS si demandé.

---

## **Script PowerShell**

À exécuter sur RTR en administrateur :

```powershell
# ==========================================
# Configuration PSK L2TP/IPsec RRAS
# ==========================================

$PresharedKey = "Pa$$w0rd"

Write-Host "Configuration de la clé IPsec L2TP..." -ForegroundColor Cyan

New-ItemProperty `
    -Path "HKLM:\SYSTEM\CurrentControlSet\Services\RemoteAccess\Parameters" `
    -Name "PSK" `
    -PropertyType String `
    -Value $PresharedKey `
    -Force

Write-Host "Clé L2TP/IPsec configurée." -ForegroundColor Green

Restart-Service RemoteAccess

Write-Host "Service RRAS redémarré." -ForegroundColor Green
```

![[Pasted image 20260526101214.png]]
# **Tâche 2 – Ouvrir les ports nécessaires sur le pare-feu**

## **Ports requis**
| **Port** | **Protocole** | **Usage**         |
| -------- | ------------- | ----------------- |
| UDP 500  | IKE           | Négociation IPsec |
| UDP 4500 | NAT-T         | Traversée NAT     |
| UDP 1701 | L2TP          | Tunnel VPN        |
---

## **Script PowerShell**

```powershell
# ==========================================
# Ouverture des ports L2TP/IPsec
# ==========================================

New-NetFirewallRule `
    -DisplayName "L2TP UDP 1701" `
    -Direction Inbound `
    -Protocol UDP `
    -LocalPort 1701 `
    -Action Allow

New-NetFirewallRule `
    -DisplayName "IPsec IKE UDP 500" `
    -Direction Inbound `
    -Protocol UDP `
    -LocalPort 500 `
    -Action Allow

New-NetFirewallRule `
    -DisplayName "IPsec NAT-T UDP 4500" `
    -Direction Inbound `
    -Protocol UDP `
    -LocalPort 4500 `
    -Action Allow

Write-Host "Règles Firewall créées." -ForegroundColor Green
```

# **Tâche 3 – Désactiver PPTP sur RTR**

Cette étape doit être réalisée uniquement après validation du fonctionnement L2TP.

## **Instructions UI**

1. Ouvrir :
    - **Routage et accès distant**
2. Clic droit sur le serveur :
    - **Propriétés**
3. Onglet :
    - **Sécurité**
4. Dans :
    - **Protocoles VPN**
5. Décocher :
    - ❌ **PPTP**
6. Laisser :
    - ✅ **L2TP**
7. Cliquer sur :
    - **OK**
8. Redémarrer le service RRAS.

---

# **Tâche 4 – Configurer le client VPN G1-CL1 en L2TP/IPsec**

## **Instructions UI**
![[Capture d’écran 2026-05-26 à 10.24.20.png]]
1. Sur **G1-CL1**, ouvrir :

```
Paramètres
→ Réseau et Internet
→ VPN
```

2. Modifier la connexion VPN existante.
3. Dans :
    
    - **Type de VPN**  
        sélectionner :


```
L2TP/IPsec avec clé pré-partagée
```

4. Dans :
    
    - **Clé pré-partagée**  
        entrer :

```
Pa$$w0rd
```

5. Méthode d’authentification :
    - **Nom d’utilisateur et mot de passe**
6. Enregistrer.

---

## **Configuration avancée**

1. Ouvrir :
    - **Panneau de configuration**
    - **Centre Réseau et partage**
    - **Modifier les paramètres de la carte**
2. Clic droit sur le VPN :
    - **Propriétés**
3. Onglet :
    - **Sécurité**
4. Vérifier :

| **Paramètre**    | **Valeur** |
| ---------------- | ---------- |
| Type VPN         | L2TP/IPsec |
| Authentification | MS-CHAP v2 |
| Chiffrement      | Requis     |

# **Tâche 5 – Tester la connexion VPN**

1. Depuis **G1-CL1**, lancer la connexion VPN.
2. Utiliser :

| **Champ**    | **Valeur**    |
| ------------ | ------------- |
| Utilisateur  | Administrator |
| Mot de passe | Pa$$w0rd      |

3. Vérifier :
    - attribution d’une IP VPN
    - accès réseau
    - authentification NPS

---

# **Tâche 6 – Vérifier les journaux NPS**

## **Vérification côté serveur NPS**

1. Sur **Arabelle**, ouvrir :

```
**Observateur d’événements
→ Journaux personnalisés
→ Server Roles
→ Network Policy and Access Services**

```


2. Vérifier :
    - authentification acceptée
    - utilisateur connecté
    - type de tunnel L2TP

---

# **Résultat attendu**

- Le serveur RTR accepte les connexions **L2TP/IPsec**
- L’authentification passe toujours via **NPS/RADIUS**
- PPTP est désactivé
- Le client obtient une connexion VPN sécurisée

---

# **Questions de réflexion**

## **1. Pourquoi L2TP/IPsec est-il plus sécurisé que PPTP ?**

L2TP/IPsec utilise IPsec pour le chiffrement fort et l’intégrité des données, alors que PPTP repose sur MS-CHAPv2 dont les mécanismes cryptographiques sont aujourd’hui considérés comme vulnérables.

---

## **2. Quel est le rôle d’IPsec dans L2TP ?**

IPsec assure :

- le chiffrement des données
- l’authentification des pairs
- l’intégrité des paquets
- la protection contre les attaques réseau

---

## **3. Quels ports sont nécessaires pour L2TP/IPsec ?**

- UDP 500
- UDP 4500
- UDP 1701