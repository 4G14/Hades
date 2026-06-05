# ============================================================
#  07_Configure-GPO.ps1
#  Crée et configure les stratégies de groupe (GPO).
#  - Restriction horaires (20h-6h)
#  - Blocage USB (sauf IT)
#  - Déploiement f.lux pour Ana Garcia
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS
# ============================================================

param(
    [string]$DomainDN          = "DC=hygie31,DC=local",
    [string]$DomainName        = "hygie31.local",
    [string]$ITGroupName       = "GG-IT-Service",
    [string]$FluxInstallerPath = "\\SRV-DC-PARIS\Software$\flux\flux-setup.msi",
    [string]$FluxTargetUser    = "ana.garcia"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory
Import-Module GroupPolicy

Write-Host "`n=== ÉTAPE 7 : Configuration des stratégies de groupe (GPO) ===" -ForegroundColor Cyan

# ══════════════════════════════════════════════════════════════
#  7.1 — GPO Restriction Horaires (20h00 - 06h00)
# ══════════════════════════════════════════════════════════════
Write-Host "`n[7.1] GPO — Restriction des horaires de connexion..." -ForegroundColor Yellow

$gpoHoraires = "GPO-Restriction-Horaires"
$existingGPO = Get-GPO -Name $gpoHoraires -ErrorAction SilentlyContinue

if ($existingGPO) {
    Write-Host "  GPO '$gpoHoraires' existe déjà — SKIP" -ForegroundColor Green
} else {
    $gpo = New-GPO -Name $gpoHoraires -Comment "Interdit la connexion entre 20h00 et 06h00 pour tous les utilisateurs"
    Write-Host "  GPO '$gpoHoraires' créée — OK" -ForegroundColor Green
}

# Lier la GPO au domaine
$linkedGPO = Get-GPLink -Target $DomainDN -ErrorAction SilentlyContinue |
             Where-Object { $_.DisplayName -eq $gpoHoraires }

# Note : Get-GPLink n'est pas toujours disponible, on utilise une approche alternative
try {
    New-GPLink -Name $gpoHoraires -Target $DomainDN -LinkEnabled Yes -ErrorAction Stop
    Write-Host "  GPO liée au domaine — OK" -ForegroundColor Green
} catch {
    if ($_.Exception.Message -like "*already linked*") {
        Write-Host "  GPO déjà liée au domaine — SKIP" -ForegroundColor Green
    } else {
        Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# Application des restrictions horaires via script de logon
# Les heures de connexion se configurent par utilisateur via Set-ADUser -LogonHours
Write-Host "  Application des restrictions horaires sur les utilisateurs..." -ForegroundColor Yellow

# Construire le masque horaire : autorisé de 06h00 à 20h00, bloqué sinon
# LogonHours est un tableau de 21 octets (168 bits = 24h × 7 jours)
# Chaque bit = 1 heure, 1 = autorisé, 0 = interdit
# Ordre : Dimanche 0h-7h, Dimanche 8h-15h, Dimanche 16h-23h, Lundi 0h-7h...

function New-LogonHoursRestricted {
    [byte[]]$hours = New-Object byte[] 21

    for ($day = 0; $day -lt 7; $day++) {
        $baseIndex = $day * 3

        # Octet 1 : heures 0-7   → bits 6,7 = heures 6,7 autorisées
        # Heures 0-5 interdites (bits 0-5 = 0), heures 6-7 autorisées (bits 6-7 = 1)
        $hours[$baseIndex] = 0xC0  # 11000000 = heures 6,7 autorisées

        # Octet 2 : heures 8-15  → toutes autorisées
        $hours[$baseIndex + 1] = 0xFF  # 11111111 = heures 8-15 autorisées

        # Octet 3 : heures 16-23 → bits 0-3 = heures 16-19 autorisées, bits 4-7 = heures 20-23 interdites
        $hours[$baseIndex + 2] = 0x0F  # 00001111 = heures 16-19 autorisées
    }

    return $hours
}

$restrictedHours = New-LogonHoursRestricted

# Appliquer aux utilisateurs (hors groupe IT)
$allUsers = Get-ADUser -Filter * -SearchBase $DomainDN -Properties MemberOf |
            Where-Object { $_.SamAccountName -notin @('Administrator', 'Guest', 'krbtgt', 'DefaultAccount') }

$itMembers = Get-ADGroupMember -Identity $ITGroupName -ErrorAction SilentlyContinue |
             Select-Object -ExpandProperty SamAccountName

foreach ($user in $allUsers) {
    if ($user.SamAccountName -in $itMembers) {
        Write-Host "    $($user.SamAccountName) — membre IT, pas de restriction horaire" -ForegroundColor Yellow
        continue
    }
    Set-ADUser -Identity $user.SamAccountName -LogonHours $restrictedHours
    Write-Host "    $($user.SamAccountName) — restriction 06h00-20h00 appliquée" -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  7.2 — GPO Blocage USB (sauf IT)
# ══════════════════════════════════════════════════════════════
Write-Host "`n[7.2] GPO — Blocage des périphériques USB amovibles..." -ForegroundColor Yellow

$gpoUSB = "GPO-Blocage-USB"
$existingGPOUSB = Get-GPO -Name $gpoUSB -ErrorAction SilentlyContinue

if ($existingGPOUSB) {
    Write-Host "  GPO '$gpoUSB' existe déjà" -ForegroundColor Green
} else {
    $gpo = New-GPO -Name $gpoUSB -Comment "Bloque les périphériques USB amovibles (sauf service IT)"
    Write-Host "  GPO '$gpoUSB' créée — OK" -ForegroundColor Green
}

# Configuration du blocage USB via les clés de registre GPO
# Bloquer l'installation de périphériques de stockage amovibles
$gpoUSBObj = Get-GPO -Name $gpoUSB

# Clé de registre : Empêcher l'installation de périphériques amovibles
# HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions
$regPath = "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions"

# DenyRemovableDevices = 1
try {
    Set-GPRegistryValue -Name $gpoUSB -Key $regPath -ValueName "DenyRemovableDevices" -Type DWord -Value 1
    Write-Host "  Registre DenyRemovableDevices = 1 — OK" -ForegroundColor Green
} catch {
    Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
}

# Bloquer l'accès en lecture/écriture aux périphériques amovibles
$removableStoragePath = "HKLM\SOFTWARE\Policies\Microsoft\Windows\RemovableStorageDevices\{53f5630d-b6bf-11d0-94f2-00a0c91efb8b}"

try {
    Set-GPRegistryValue -Name $gpoUSB -Key $removableStoragePath -ValueName "Deny_Read" -Type DWord -Value 1
    Set-GPRegistryValue -Name $gpoUSB -Key $removableStoragePath -ValueName "Deny_Write" -Type DWord -Value 1
    Write-Host "  Registre Deny_Read/Deny_Write = 1 — OK" -ForegroundColor Green
} catch {
    Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
}

# Lier la GPO au domaine
try {
    New-GPLink -Name $gpoUSB -Target $DomainDN -LinkEnabled Yes -ErrorAction Stop
    Write-Host "  GPO liée au domaine — OK" -ForegroundColor Green
} catch {
    if ($_.Exception.Message -like "*already linked*") {
        Write-Host "  GPO déjà liée au domaine — SKIP" -ForegroundColor Green
    } else {
        Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# Configurer l'exemption du groupe IT via le filtrage de sécurité
Write-Host "  Configuration de l'exemption IT..." -ForegroundColor Yellow

# Supprimer "Authenticated Users" du filtrage de sécurité
try {
    Set-GPPermission -Name $gpoUSB -TargetName "Authenticated Users" -TargetType Group -PermissionLevel GpoRead -Replace
    Write-Host "  Authenticated Users : lecture seule (pas d'application) — OK" -ForegroundColor Green
} catch {
    Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
}

# Ajouter "Domain Users" sauf IT (via filtrage WMI ou appliqué à une OU spécifique)
# Créer un groupe qui exclut IT pour l'application
$applyGroup = "GG-USB-Blocked-Users"
$existApplyGroup = Get-ADGroup -Filter "Name -eq '$applyGroup'" -ErrorAction SilentlyContinue
if (-not $existApplyGroup) {
    New-ADGroup -Name $applyGroup -SamAccountName $applyGroup `
                -GroupScope Global -GroupCategory Security `
                -Path "OU=Groupes,OU=Paris,$DomainDN" `
                -Description "Utilisateurs soumis au blocage USB"
    Write-Host "  Groupe '$applyGroup' créé" -ForegroundColor Green

    # Ajouter tous les utilisateurs sauf IT
    $nonITUsers = $allUsers | Where-Object { $_.SamAccountName -notin $itMembers }
    foreach ($u in $nonITUsers) {
        Add-ADGroupMember -Identity $applyGroup -Members $u.SamAccountName -ErrorAction SilentlyContinue
    }
    Write-Host "  Utilisateurs non-IT ajoutés au groupe — OK" -ForegroundColor Green
} else {
    Write-Host "  Groupe '$applyGroup' existe déjà — SKIP" -ForegroundColor Green
}

# Appliquer la GPO au groupe
try {
    Set-GPPermission -Name $gpoUSB -TargetName $applyGroup -TargetType Group -PermissionLevel GpoApply
    Write-Host "  GPO appliquée au groupe '$applyGroup' (exclut IT) — OK" -ForegroundColor Green
} catch {
    Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
}

# ══════════════════════════════════════════════════════════════
#  7.3 — GPO Déploiement f.lux pour Ana Garcia
# ══════════════════════════════════════════════════════════════
Write-Host "`n[7.3] GPO — Déploiement de f.lux pour $FluxTargetUser..." -ForegroundColor Yellow

$gpoFlux = "GPO-Deploy-Flux"
$existingGPOFlux = Get-GPO -Name $gpoFlux -ErrorAction SilentlyContinue

if ($existingGPOFlux) {
    Write-Host "  GPO '$gpoFlux' existe déjà" -ForegroundColor Green
} else {
    $gpo = New-GPO -Name $gpoFlux -Comment "Déploiement automatique de f.lux pour Ana Garcia"
    Write-Host "  GPO '$gpoFlux' créée — OK" -ForegroundColor Green
}

# Vérification que le MSI est accessible
Write-Host "  Vérification du chemin de l'installeur : $FluxInstallerPath" -ForegroundColor Yellow
if (Test-Path $FluxInstallerPath) {
    Write-Host "  Installeur trouvé — OK" -ForegroundColor Green
} else {
    Write-Host "  ATTENTION : Installeur non trouvé à '$FluxInstallerPath'" -ForegroundColor Red
    Write-Host "  Téléchargez f.lux depuis https://justgetflux.com/ et placez le MSI dans le partage." -ForegroundColor Yellow
    Write-Host "  Chemin attendu : \\SRV-DC-PARIS\Software$\flux\flux-setup.msi" -ForegroundColor Yellow
}

# Créer une OU dédiée pour Ana Garcia (pour cibler la GPO)
$anaOU = "OU=Deploy-Flux,OU=Nantes,$DomainDN"
try {
    Get-ADOrganizationalUnit -Identity $anaOU -ErrorAction Stop | Out-Null
    Write-Host "  OU '$anaOU' existe déjà — SKIP" -ForegroundColor Green
} catch {
    New-ADOrganizationalUnit -Name "Deploy-Flux" -Path "OU=Nantes,$DomainDN" -ProtectedFromAccidentalDeletion $false
    Write-Host "  OU 'Deploy-Flux' créée sous Nantes — OK" -ForegroundColor Green
}

# Déplacer Ana Garcia dans cette OU
$anaUser = Get-ADUser -Filter "SamAccountName -eq '$FluxTargetUser'" -ErrorAction SilentlyContinue
if ($anaUser) {
    if ($anaUser.DistinguishedName -notlike "*Deploy-Flux*") {
        Move-ADObject -Identity $anaUser.DistinguishedName -TargetPath $anaOU
        Write-Host "  $FluxTargetUser déplacée dans OU Deploy-Flux — OK" -ForegroundColor Green
    } else {
        Write-Host "  $FluxTargetUser déjà dans OU Deploy-Flux — SKIP" -ForegroundColor Green
    }
} else {
    Write-Host "  ATTENTION : Utilisateur '$FluxTargetUser' introuvable. Exécutez d'abord 03_Create-AD-Structure.ps1." -ForegroundColor Yellow
}

# Lier la GPO à l'OU Deploy-Flux
try {
    New-GPLink -Name $gpoFlux -Target $anaOU -LinkEnabled Yes -ErrorAction Stop
    Write-Host "  GPO liée à l'OU Deploy-Flux — OK" -ForegroundColor Green
} catch {
    if ($_.Exception.Message -like "*already linked*") {
        Write-Host "  GPO déjà liée — SKIP" -ForegroundColor Green
    } else {
        Write-Host "  INFO : $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# Note : Le déploiement logiciel MSI via GPO nécessite une configuration
# via la console GPMC (User Configuration > Software Settings > Software Installation)
Write-Host @"

  ╔══════════════════════════════════════════════════════════╗
  ║  CONFIGURATION MANUELLE REQUISE (GPMC)                  ║
  ╠══════════════════════════════════════════════════════════╣
  ║                                                          ║
  ║  1. Ouvrir gpmc.msc                                      ║
  ║  2. Éditer la GPO 'GPO-Deploy-Flux'                      ║
  ║  3. Aller dans :                                         ║
  ║     User Configuration                                   ║
  ║       > Policies                                         ║
  ║         > Software Settings                              ║
  ║           > Software Installation                        ║
  ║  4. Clic droit > New > Package                           ║
  ║  5. Sélectionner : $FluxInstallerPath                    ║
  ║  6. Choisir 'Assigned' pour installation automatique     ║
  ║                                                          ║
  ╚══════════════════════════════════════════════════════════╝

"@ -ForegroundColor Cyan

# ══════════════════════════════════════════════════════════════
#  7.4 — Résumé des GPO
# ══════════════════════════════════════════════════════════════
Write-Host "[7.4] Résumé des GPO configurées :" -ForegroundColor Yellow

Get-GPO -All | Where-Object { $_.DisplayName -like "GPO-*" } |
    Format-Table DisplayName, GpoStatus, CreationTime, ModificationTime -AutoSize

Write-Host "`n=== Fin de l'étape 7 ===" -ForegroundColor Cyan
