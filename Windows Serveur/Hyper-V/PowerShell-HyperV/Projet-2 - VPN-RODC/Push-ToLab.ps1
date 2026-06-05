# ============================================================
#  Push-ToLab.ps1 — Installe les scripts et data dans le lab
#  À exécuter LOCALEMENT après un git clone sur le serveur.
#
#  Usage :
#    .\Push-ToLab.ps1                       # Déploie tout
#    .\Push-ToLab.ps1 -Target HyperV       # Scripts Hyper-V uniquement
#    .\Push-ToLab.ps1 -Target AD           # Scripts AD uniquement
# ============================================================

param(
    [ValidateSet("All", "HyperV", "AD")]
    [string]$Target = "All"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Chargement de la configuration ────────────────────────────
. "$PSScriptRoot\Config.ps1"

$localScripts = "$PSScriptRoot\scripts"
$localData    = "$PSScriptRoot\data"

Write-Host "`n╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Push-ToLab — Installation locale des scripts     ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host "  Cible : $Target" -ForegroundColor Yellow
Write-Host ""

# ══════════════════════════════════════════════════════════════
#  Fonction utilitaire — copie locale
# ══════════════════════════════════════════════════════════════
function Copy-ToLocal {
    param(
        [string]$Destination,
        [string[]]$Files
    )

    if (-not (Test-Path $Destination)) {
        New-Item -Path $Destination -ItemType Directory -Force | Out-Null
        Write-Host "    [NEW] Répertoire créé : $Destination" -ForegroundColor Green
    }

    # Encodage UTF-8 avec BOM (compatible PowerShell ISE / Windows Server)
    $utf8BOM = New-Object System.Text.UTF8Encoding $true

    foreach ($file in $Files) {
        if (-not (Test-Path $file)) {
            Write-Host "    [WARN] Absent : $file" -ForegroundColor Yellow
            continue
        }
        $fileName = Split-Path $file -Leaf
        $destPath = "$Destination\$fileName"

        # Préparer le contenu final (avec ré-encodage BOM si texte)
        $ext = [System.IO.Path]::GetExtension($file).ToLower()
        $isText = $ext -in @(".ps1", ".csv", ".txt", ".md")

        if ($isText) {
            $content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
            $newBytes = $utf8BOM.GetPreamble() + $utf8BOM.GetBytes($content)
        } else {
            $newBytes = [System.IO.File]::ReadAllBytes($file)
        }

        # Comparer hash SHA256 avec le fichier distant existant
        if (Test-Path $destPath) {
            $existingHash = (Get-FileHash -Path $destPath -Algorithm SHA256).Hash
            $newHash = [BitConverter]::ToString(
                [Security.Cryptography.SHA256]::Create().ComputeHash($newBytes)
            ).Replace("-","")

            if ($existingHash -eq $newHash) {
                Write-Host "    [SKIP] $fileName (identique)" -ForegroundColor DarkGray
                continue
            }
        }

        # Écriture du fichier mis à jour
        if ($isText) {
            [System.IO.File]::WriteAllText($destPath, $content, $utf8BOM)
        } else {
            Copy-Item -Path $file -Destination $destPath -Force
        }
        Write-Host "    [UPD] $fileName → $Destination\" -ForegroundColor Green
    }
}

# ══════════════════════════════════════════════════════════════
#  Hyper-V : scripts + CSVs → C:\HYPER-V\
# ══════════════════════════════════════════════════════════════
if ($Target -in @("All", "HyperV")) {
    Write-Host "── Hyper-V ──" -ForegroundColor Cyan

    # Scripts (00a, 00b)
    Write-Host "  Scripts → $($Config.RemoteScripts)" -ForegroundColor White
    $hvScripts = Get-ChildItem -Path $localScripts -Filter "00*.ps1" | Select-Object -ExpandProperty FullName
    Copy-ToLocal -Destination $Config.RemoteScripts -Files $hvScripts

    # Data (CSVs)
    Write-Host "  Data    → $($Config.HyperVRoot)" -ForegroundColor White
    $hvData = @(
        "$localData\VMs.csv"
        "$localData\Switches.csv"
    )
    Copy-ToLocal -Destination $Config.HyperVRoot -Files $hvData

    Write-Host "  [DONE] Hyper-V prêt.`n" -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
#  AD : scripts + CSVs → C:\Deploy-AD\
# ══════════════════════════════════════════════════════════════
if ($Target -in @("All", "AD")) {
    Write-Host "── Active Directory ──" -ForegroundColor Cyan

    # Scripts (01 à 08)
    Write-Host "  Scripts → $($Config.Paths.ScriptsRemote)" -ForegroundColor White
    $adScripts = Get-ChildItem -Path $localScripts -Filter "0[1-8]*.ps1" | Select-Object -ExpandProperty FullName
    Copy-ToLocal -Destination $Config.Paths.ScriptsRemote -Files $adScripts

    # Config.ps1 (pour exécution autonome — en UTF-8 BOM)
    $utf8BOM = New-Object System.Text.UTF8Encoding $true
    $configContent = [System.IO.File]::ReadAllText("$PSScriptRoot\Config.ps1", [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText("$($Config.Paths.ScriptsRemote)\Config.ps1", $configContent, $utf8BOM)
    Write-Host "    [OK] Config.ps1 → $($Config.Paths.ScriptsRemote)\" -ForegroundColor Green

    # Data (CSVs AD)
    $remoteData = "$($Config.Paths.ScriptsRemote)\data"
    Write-Host "  Data    → $remoteData" -ForegroundColor White
    $adData = @(
        "$localData\Users.csv"
        "$localData\Groups.csv"
        "$localData\GroupMembers.csv"
    )
    Copy-ToLocal -Destination $remoteData -Files $adData

    Write-Host "  [DONE] AD prêt.`n" -ForegroundColor Green
}

# ══════════════════════════════════════════════════════════════
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Installation terminée                            ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Prochaine étape :" -ForegroundColor Yellow
if ($Target -in @("All", "HyperV")) {
    Write-Host "    cd $($Config.RemoteScripts)" -ForegroundColor White
    Write-Host "    .\00a_Create-Switches.ps1 -CsvPath $($Config.HyperVRoot)\Switches.csv" -ForegroundColor White
    Write-Host "    .\00b_Create-VMs.ps1 -CsvPath $($Config.HyperVRoot)\VMs.csv" -ForegroundColor White
}
if ($Target -in @("All", "AD")) {
    Write-Host "    cd $($Config.Paths.ScriptsRemote)" -ForegroundColor White
    Write-Host "    .\01_Install-ADDS-Paris.ps1" -ForegroundColor White
}
Write-Host ""
