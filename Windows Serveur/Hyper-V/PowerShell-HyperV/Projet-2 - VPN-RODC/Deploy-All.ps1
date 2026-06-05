# ============================================================
#  Deploy-All.ps1 — Orchestrateur principal
#  Déploiement de l'infrastructure AD inter-sites Paris/Nantes
# ============================================================
#
#  Usage :
#    .\Deploy-All.ps1                        # Toutes les étapes
#    .\Deploy-All.ps1 -Step HyperV           # Étape 0 — Lab Hyper-V
#    .\Deploy-All.ps1 -Step ADDS             # Étape 1 uniquement
#    .\Deploy-All.ps1 -Step Storage          # Étape 2 uniquement
#    .\Deploy-All.ps1 -Step ADStructure      # Étape 3 uniquement
#    .\Deploy-All.ps1 -Step RODC             # Étape 4 uniquement
#    .\Deploy-All.ps1 -Step Replication      # Étape 5 uniquement
#    .\Deploy-All.ps1 -Step VPN              # Étape 6 uniquement
#    .\Deploy-All.ps1 -Step GPO              # Étape 7 uniquement
#    .\Deploy-All.ps1 -Step Verify           # Étape 8 uniquement
# ============================================================

param(
    [ValidateSet("All", "HyperV", "ADDS", "Storage", "ADStructure", "RODC", "Replication", "VPN", "GPO", "Verify")]
    [string]$Step = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Chargement de la configuration ────────────────────────────
. "$PSScriptRoot\Config.ps1"

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Déploiement Infrastructure AD Inter-Sites                ║" -ForegroundColor Cyan
Write-Host "║   Paris (RWDC) ←→ Nantes (RODC Core)                      ║" -ForegroundColor Cyan
Write-Host "║   Domaine : $($Config.DomainName)                                  ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Mode     : $Step" -ForegroundColor Yellow
Write-Host "  Date     : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Yellow
Write-Host ""

# ── Collecte des identifiants ─────────────────────────────────
if ($Step -in @("All", "HyperV")) {
    Write-Host "Identifiants Hyper-V nécessaires." -ForegroundColor Cyan
    $hvCred = Get-Credential -UserName $Config.HyperVUser -Message "Mot de passe Hyper-V ($($Config.HyperVHost))"
} else {
    $hvCred = $null
}

if ($Step -in @("All", "RODC", "Replication", "Verify")) {
    Write-Host "Identifiants nécessaires pour les opérations distantes." -ForegroundColor Cyan
    $cred = Get-Credential -Message "Identifiants administrateur du domaine $($Config.DomainName)"
} else {
    $cred = $null
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 0 : Provisionnement du lab Hyper-V
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "HyperV")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 0 : Provisionnement du lab Hyper-V" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    # Test de connectivité PSRemoting vers l'hôte Hyper-V
    try {
        $null = Invoke-Command -ComputerName $Config.HyperVHost -Credential $hvCred `
            -ScriptBlock { $env:COMPUTERNAME } -ErrorAction Stop
        Write-Host "  [AUTH] Connexion à HYPERV ($($Config.HyperVHost)) OK." -ForegroundColor Green
    } catch {
        Write-Host "  [AUTH] ERREUR : $_" -ForegroundColor Red
        exit 1
    }

    $hvSession = New-PSSession -ComputerName $Config.HyperVHost -Credential $hvCred

    # Créer le dossier scripts distant
    Invoke-Command -Session $hvSession -ScriptBlock {
        param($dir)
        if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
    } -ArgumentList $Config.RemoteScripts

    # --- 0a. Switches ---
    Write-Host "`n  ── 0a. Création des switches virtuels ──" -ForegroundColor Blue
    Copy-Item -Path "$($Config.Paths.ScriptsLocal)\00a_Create-Switches.ps1" `
              -Destination "$($Config.RemoteScripts)\00a_Create-Switches.ps1" `
              -ToSession $hvSession -Force

    # Copier le CSV Switches
    Copy-Item -Path "$($Config.Paths.DataLocal)\Switches.csv" `
              -Destination "$($Config.HyperVRoot)\Switches.csv" `
              -ToSession $hvSession -Force

    Invoke-Command -Session $hvSession -ScriptBlock {
        param($scriptPath, $csvPath)
        & $scriptPath -CsvPath $csvPath
    } -ArgumentList "$($Config.RemoteScripts)\00a_Create-Switches.ps1",
                     "$($Config.HyperVRoot)\Switches.csv"

    # --- 0b. Création des VMs ---
    Write-Host "`n  ── 0b. Création des VMs ──" -ForegroundColor Blue

    # Copier le CSV
    Copy-Item -Path "$($Config.Paths.DataLocal)\VMs.csv" `
              -Destination $Config.CsvRemotePath `
              -ToSession $hvSession -Force

    # Copier le script
    Copy-Item -Path "$($Config.Paths.ScriptsLocal)\00b_Create-VMs.ps1" `
              -Destination "$($Config.RemoteScripts)\00b_Create-VMs.ps1" `
              -ToSession $hvSession -Force

    Invoke-Command -Session $hvSession -ScriptBlock {
        param($scriptPath, $csvPath, $isoWin, $isoOPN)
        & $scriptPath -CsvPath $csvPath -IsoWinSrv2019 $isoWin -IsoOPNsense $isoOPN
    } -ArgumentList "$($Config.RemoteScripts)\00b_Create-VMs.ps1",
                     $Config.CsvRemotePath,
                     $Config.IsoWinSrv2019,
                     $Config.IsoOPNsense

    Remove-PSSession $hvSession
    Write-Host "`n  Étape 0 terminée. Installez les OS avant de continuer." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 1 : Installation ADDS sur Paris
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "ADDS")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 1/8 : Installation ADDS — Site de Paris" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\01_Install-ADDS-Paris.ps1" `
        -DomainName $Config.DomainName `
        -DomainNetBIOS $Config.DomainNetBIOS `
        -ForestLevel $Config.ForestLevel `
        -DomainLevel $Config.DomainLevel `
        -ServerIP $Config.Paris.IP `
        -Mask $Config.Paris.Mask `
        -Gateway $Config.Paris.Gateway `
        -DNS1 $Config.Paris.DNS1 `
        -DNS2 $Config.Paris.DNS2

    Write-Host "`n  Étape 1 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 2 : Configuration du stockage
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "Storage")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 2/8 : Configuration du stockage (Lecteur D:)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\02_Configure-Storage.ps1" `
        -DiskNumber $Config.Storage.DiskNumber `
        -DriveLetter $Config.Storage.DriveLetter `
        -Label $Config.Storage.Label `
        -FileSystem $Config.Storage.FileSystem

    Write-Host "`n  Étape 2 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 3 : Création de la structure AD
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "ADStructure")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 3/8 : Structure AD (Sites, OUs, Groupes, Users)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\03_Create-AD-Structure.ps1" `
        -DomainDN "DC=hygie31,DC=local" `
        -DomainName $Config.DomainName `
        -UsersCsv "$($Config.Paths.DataLocal)\Users.csv" `
        -GroupsCsv "$($Config.Paths.DataLocal)\Groups.csv" `
        -MembersCsv "$($Config.Paths.DataLocal)\GroupMembers.csv" `
        -ParisSubnet $Config.Paris.Subnet `
        -NantesSubnet $Config.Nantes.Subnet

    Write-Host "`n  Étape 3 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 4 : Installation du RODC à Nantes
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "RODC")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 4/8 : Installation RODC — Site de Nantes (Core)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    Write-Host "`n  Ce script doit être exécuté LOCALEMENT sur le serveur de Nantes." -ForegroundColor Yellow
    Write-Host "  Copie des scripts vers le serveur distant..." -ForegroundColor Yellow

    try {
        $session = New-PSSession -ComputerName $Config.Nantes.IP -Credential $cred

        # Créer le répertoire distant
        Invoke-Command -Session $session -ScriptBlock {
            param($path)
            if (-not (Test-Path $path)) { New-Item -Path $path -ItemType Directory -Force | Out-Null }
        } -ArgumentList $Config.Paths.ScriptsRemote

        # Copier le script RODC
        Copy-Item -Path "$($Config.Paths.ScriptsLocal)\04_Install-RODC-Nantes.ps1" `
                  -Destination "$($Config.Paths.ScriptsRemote)\04_Install-RODC-Nantes.ps1" `
                  -ToSession $session -Force

        Write-Host "  Scripts copiés vers $($Config.Nantes.IP):$($Config.Paths.ScriptsRemote)" -ForegroundColor Green

        # Exécution distante
        Invoke-Command -Session $session -ScriptBlock {
            param($scriptPath, $domainName, $serverName, $siteName, $ip, $mask, $gw, $dns1, $dns2, $parisIP)
            & $scriptPath `
                -DomainName $domainName `
                -ServerName $serverName `
                -SiteName $siteName `
                -ServerIP $ip `
                -Mask $mask `
                -Gateway $gw `
                -DNS1 $dns1 `
                -DNS2 $dns2 `
                -ParisIP $parisIP
        } -ArgumentList @(
            "$($Config.Paths.ScriptsRemote)\04_Install-RODC-Nantes.ps1",
            $Config.DomainName,
            $Config.Nantes.ServerName,
            $Config.Nantes.SiteName,
            $Config.Nantes.IP,
            $Config.Nantes.Mask,
            $Config.Nantes.Gateway,
            $Config.Nantes.DNS1,
            $Config.Nantes.DNS2,
            $Config.Paris.IP
        )

        Remove-PSSession $session
    } catch {
        Write-Host "  ERREUR : Impossible de se connecter à $($Config.Nantes.IP)" -ForegroundColor Red
        Write-Host "  $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "  Exécutez manuellement 04_Install-RODC-Nantes.ps1 sur le serveur de Nantes." -ForegroundColor Yellow
    }

    Write-Host "`n  Étape 4 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 5 : Configuration de la réplication
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "Replication")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 5/8 : Réplication AD (Paris ↔ Nantes)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\05_Configure-Replication.ps1" `
        -DomainName $Config.DomainName `
        -ParisDC $Config.Paris.ServerName `
        -NantesDC $Config.Nantes.ServerName

    Write-Host "`n  Étape 5 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 6 : Configuration VPN
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "VPN")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 6/8 : Configuration VPN IPsec (OPNsense)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\06_Configure-VPN.ps1" `
        -ParisPublicIP $Config.VPN.ParisPublicIP `
        -NantesPublicIP $Config.VPN.NantesPublicIP `
        -ParisSubnet $Config.VPN.ParisSubnet `
        -NantesSubnet $Config.VPN.NantesSubnet `
        -ParisDCIP $Config.Paris.IP `
        -NantesDCIP $Config.Nantes.IP

    Write-Host "`n  Étape 6 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 7 : Stratégies de groupe
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "GPO")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 7/8 : Stratégies de groupe (GPO)" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\07_Configure-GPO.ps1" `
        -DomainDN "DC=hygie31,DC=local" `
        -DomainName $Config.DomainName `
        -ITGroupName $Config.GPO.BlockUSB.ExemptGroup `
        -FluxInstallerPath $Config.GPO.DeployFlux.InstallerPath `
        -FluxTargetUser $Config.GPO.DeployFlux.TargetUser

    Write-Host "`n  Étape 7 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  ÉTAPE 8 : Vérification
# ══════════════════════════════════════════════════════════════
if ($Step -in @("All", "Verify")) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "  ÉTAPE 8/8 : Vérification de l'infrastructure" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

    & "$($Config.Paths.ScriptsLocal)\08_Verify-Infrastructure.ps1" `
        -DomainName $Config.DomainName `
        -DomainDN "DC=hygie31,DC=local" `
        -ParisDC $Config.Paris.ServerName `
        -NantesDC $Config.Nantes.ServerName `
        -ParisDCIP $Config.Paris.IP `
        -NantesDCIP $Config.Nantes.IP

    Write-Host "`n  Étape 8 terminée." -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  FIN
# ══════════════════════════════════════════════════════════════
Write-Host "`n╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║              Déploiement terminé                           ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host "  Heure de fin : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Yellow
Write-Host ""
