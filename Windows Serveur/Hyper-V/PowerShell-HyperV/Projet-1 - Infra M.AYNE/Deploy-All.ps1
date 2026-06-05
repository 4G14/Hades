# ============================================================
# Deploy-All.ps1 — Orchestrateur principal
# Équivalent de site.yml dans Ansible
#
# Usage :
#   .\Deploy-All.ps1                        (toutes les étapes)
#   .\Deploy-All.ps1 -Step Switches
#   .\Deploy-All.ps1 -Step VMs
#   .\Deploy-All.ps1 -Step Network
#   .\Deploy-All.ps1 -Step DomainJoin
# ============================================================

param(
    [ValidateSet("All","Switches","VMs","Network","DomainJoin")]
    [string]$Step = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Charger la configuration
. "$PSScriptRoot\Config.ps1"

# ---- Bannière ----
Write-Host @"
╔══════════════════════════════════════════════╗
║   HyperV Deploy — Groupe $($Config.GroupeId)                  ║
║   Domaine : $($Config.DomainName)            ║
╚══════════════════════════════════════════════╝
"@ -ForegroundColor Cyan

# ============================================================
# Authentification
# ============================================================
Write-Host "`n[AUTH] Connexion à HYPERV1 ($($Config.HyperVHost))..." -ForegroundColor White
$hvCred = Get-Credential -UserName $Config.HyperVUser -Message "Mot de passe HYPERV1 ($($Config.HyperVHost))"

# Test de connectivité PSRemoting
try {
    $null = Invoke-Command -ComputerName $Config.HyperVHost -Credential $hvCred `
        -ScriptBlock { $env:COMPUTERNAME } -ErrorAction Stop
    Write-Host "[AUTH] Connexion OK." -ForegroundColor Green
} catch {
    Write-Host "[AUTH] ERREUR : $_" -ForegroundColor Red
    exit 1
}

# Session persistante vers HYPERV1
$hvSession = New-PSSession -ComputerName $Config.HyperVHost -Credential $hvCred

# Dossier distant des scripts (créé une fois pour toutes les étapes)
Invoke-Command -Session $hvSession -ScriptBlock {
    param($dir)
    if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
} -ArgumentList $Config.RemoteScripts

# ============================================================
# Fonction utilitaire — copie + exécution à distance
# ============================================================
function Invoke-RemoteScript {
    param(
        [System.Management.Automation.Runspaces.PSSession]$Session,
        [string]$LocalScript,
        [hashtable]$Params = @{}
    )

    $scriptName  = Split-Path $LocalScript -Leaf
    $remotePath  = "$($Config.RemoteScripts)\$scriptName"

    Write-Host "`n  → Copie de '$scriptName' vers HYPERV1..." -ForegroundColor Gray

    # Créer le dossier distant si absent
    Invoke-Command -Session $Session -ScriptBlock {
        param($dir)
        if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
    } -ArgumentList $Config.RemoteScripts

    # Copier le script
    Copy-Item -Path $LocalScript -Destination $remotePath -ToSession $Session -Force

    # Construire les arguments
    $argString = ($Params.GetEnumerator() | ForEach-Object {
        "-$($_.Key) $(if ($_.Value -is [array]) { "'$($_.Value -join "','")'".Replace("','","','") } else { "'$($_.Value)'" })"
    }) -join " "

    # Exécuter
    Write-Host "  → Exécution distante..." -ForegroundColor Gray
    Invoke-Command -Session $Session -ScriptBlock {
        param($path, $args)
        & $path @($args -split " ")
    } -ArgumentList $remotePath, $argString
}

# ============================================================
# Étape 1 — Switches virtuels
# ============================================================
if ($Step -in @("All","Switches")) {
    Write-Host "`n╔═══════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║  Étape 1 — Switches virtuels  ║" -ForegroundColor Blue
    Write-Host "╚═══════════════════════════════╝" -ForegroundColor Blue

    # Copier le CSV des switches vers HYPERV1
    Write-Host "  → Copie du CSV Switches vers HYPERV1..." -ForegroundColor Gray
    Copy-Item -Path "$PSScriptRoot\data\Switches.csv" `
              -Destination $Config.SwitchCsvRemotePath `
              -ToSession $hvSession -Force

    # Copier et exécuter le script 01
    $script01 = "$PSScriptRoot\scripts\01_Create-Switches.ps1"
    Copy-Item -Path $script01 -Destination "$($Config.RemoteScripts)\01_Create-Switches.ps1" `
              -ToSession $hvSession -Force

    Invoke-Command -Session $hvSession -ScriptBlock {
        param($scriptPath, $csvPath)
        & $scriptPath -CsvPath $csvPath
    } -ArgumentList "$($Config.RemoteScripts)\01_Create-Switches.ps1", $Config.SwitchCsvRemotePath
}

# ============================================================
# Étape 2 — Création des VM depuis le CSV
# ============================================================
if ($Step -in @("All","VMs")) {
    Write-Host "`n╔═══════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║  Étape 2 — Création des VM    ║" -ForegroundColor Blue
    Write-Host "╚═══════════════════════════════╝" -ForegroundColor Blue

    # Copier le CSV vers HYPERV1
    Write-Host "  → Copie du CSV vers HYPERV1..." -ForegroundColor Gray
    Copy-Item -Path "$PSScriptRoot\data\VMs_G2.csv" `
              -Destination $Config.CsvRemotePath `
              -ToSession $hvSession -Force

    # Copier et exécuter le script
    $script02 = "$PSScriptRoot\scripts\02_Create-VMs.ps1"
    Copy-Item -Path $script02 -Destination "$($Config.RemoteScripts)\02_Create-VMs.ps1" `
              -ToSession $hvSession -Force

    Invoke-Command -Session $hvSession -ScriptBlock {
        param($scriptPath, $csvPath, $isoPath)
        & $scriptPath -CsvPath $csvPath -IsoPath $isoPath
    } -ArgumentList "$($Config.RemoteScripts)\02_Create-VMs.ps1", $Config.CsvRemotePath, $Config.IsoPath
}

# ============================================================
# Étape 3 — Reconnexion des NIC
# ============================================================
if ($Step -in @("All","Network")) {
    Write-Host "`n╔═══════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║  Étape 3 — Reconnexion NIC    ║" -ForegroundColor Blue
    Write-Host "╚═══════════════════════════════╝" -ForegroundColor Blue

    $script03 = "$PSScriptRoot\scripts\03_Reconnect-NICs.ps1"
    Copy-Item -Path $script03 -Destination "$($Config.RemoteScripts)\03_Reconnect-NICs.ps1" `
              -ToSession $hvSession -Force

    Invoke-Command -Session $hvSession -ScriptBlock {
        param($scriptPath, $vms, $sw)
        & $scriptPath -VMNames $vms -TargetSwitch $sw
    } -ArgumentList "$($Config.RemoteScripts)\03_Reconnect-NICs.ps1", $Config.VMsToReconnect, $Config.ReconnectSwitch
}

# ============================================================
# Étape 4 — Jonction au domaine
# (après installation de l'OS sur les nouvelles VM)
# ============================================================
if ($Step -in @("All","DomainJoin")) {
    Write-Host "`n╔═══════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║  Étape 4 — Jonction domaine   ║" -ForegroundColor Blue
    Write-Host "╚═══════════════════════════════╝" -ForegroundColor Blue

    $domCred = Get-Credential -UserName "$($Config.DomainNetbios)\Administrateur" `
                              -Message "Mot de passe administrateur du domaine $($Config.DomainName)"

    foreach ($vm in $Config.VMsToJoin) {
        Write-Host "`n  VM : $($vm.Name) ($($vm.IP))" -ForegroundColor White

        # Test de connectivité vers la VM
        if (-not (Test-Connection -ComputerName $vm.IP -Count 1 -Quiet)) {
            Write-Warning "  $($vm.Name) ($($vm.IP)) inaccessible — OS installé ?"
            continue
        }

        # Session PSRemoting vers la VM (via son IP)
        try {
            $vmSession = New-PSSession -ComputerName $vm.IP -Credential (
                New-Object System.Management.Automation.PSCredential(
                    "Administrateur",
                    $hvCred.Password   # réutilise le mot de passe local de l'admin
                )
            )

            # Copier et exécuter le script de jonction
            Copy-Item -Path "$PSScriptRoot\scripts\04_Join-Domain.ps1" `
                      -Destination "C:\scripts\04_Join-Domain.ps1" `
                      -ToSession $vmSession -Force

            Invoke-Command -Session $vmSession -ScriptBlock {
                param($scriptPath, $domain, $dns, $user, $pass)
                & $scriptPath -DomainName $domain -DnsServer $dns `
                              -AdminUser $user -AdminPass $pass
            } -ArgumentList "C:\scripts\04_Join-Domain.ps1",
                             $Config.DomainName,
                             $Config.DnsPrimary,
                             "$($Config.DomainNetbios)\Administrateur",
                             ($domCred.GetNetworkCredential().Password)

            Remove-PSSession $vmSession

        } catch {
            Write-Warning "  Erreur sur $($vm.Name) : $_"
        }
    }
}

# ============================================================
# Nettoyage
# ============================================================
Remove-PSSession $hvSession
Write-Host "`n[DONE] Déploiement terminé." -ForegroundColor Green
