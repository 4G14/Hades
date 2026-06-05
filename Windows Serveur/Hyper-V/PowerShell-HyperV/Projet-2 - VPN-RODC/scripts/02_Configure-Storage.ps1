# ============================================================
#  02_Configure-Storage.ps1
#  Crée et formate le lecteur D: sur le serveur ADDS de Paris.
# ============================================================
#  Exécution : Localement sur SRV-DC-PARIS
# ============================================================

param(
    [int]$DiskNumber    = 1,
    [string]$DriveLetter = "D",
    [string]$Label       = "DATA",
    [string]$FileSystem  = "NTFS"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "`n=== ÉTAPE 2 : Configuration du stockage (Lecteur D:) ===" -ForegroundColor Cyan

# ── 2.1 Vérification du disque ────────────────────────────────
Write-Host "`n[2.1] Recherche du disque $DiskNumber..." -ForegroundColor Yellow

$disk = Get-Disk -Number $DiskNumber -ErrorAction SilentlyContinue
if (-not $disk) {
    Write-Host "  ERREUR : Disque $DiskNumber introuvable. Vérifiez le matériel." -ForegroundColor Red
    Write-Host "  Disques disponibles :" -ForegroundColor Yellow
    Get-Disk | Format-Table Number, FriendlyName, Size, PartitionStyle -AutoSize
    exit 1
}

Write-Host "  Disque trouvé : $($disk.FriendlyName) — Taille : $([math]::Round($disk.Size / 1GB, 2)) GB" -ForegroundColor Green

# ── 2.2 Vérification si le lecteur D: existe déjà ────────────
$existingVolume = Get-Volume -DriveLetter $DriveLetter -ErrorAction SilentlyContinue
if ($existingVolume) {
    Write-Host "`n  Le lecteur ${DriveLetter}: existe déjà — SKIP" -ForegroundColor Green
    Write-Host "  Label : $($existingVolume.FileSystemLabel) | Taille : $([math]::Round($existingVolume.Size / 1GB, 2)) GB" -ForegroundColor Green
    Write-Host "`n=== Fin de l'étape 2 ===" -ForegroundColor Cyan
    exit 0
}

# ── 2.3 Initialisation du disque ──────────────────────────────
Write-Host "`n[2.2] Initialisation du disque..." -ForegroundColor Yellow

if ($disk.PartitionStyle -eq "RAW") {
    Initialize-Disk -Number $DiskNumber -PartitionStyle GPT
    Write-Host "  Disque initialisé en GPT — OK" -ForegroundColor Green
} else {
    Write-Host "  Disque déjà initialisé ($($disk.PartitionStyle)) — SKIP" -ForegroundColor Green
}

# ── 2.4 Création de la partition et formatage ─────────────────
Write-Host "`n[2.3] Création de la partition et formatage en $FileSystem..." -ForegroundColor Yellow

$partition = New-Partition -DiskNumber $DiskNumber -UseMaximumSize -DriveLetter $DriveLetter
Format-Volume -DriveLetter $DriveLetter -FileSystem $FileSystem -NewFileSystemLabel $Label -Confirm:$false

Write-Host "  Lecteur ${DriveLetter}: créé — Label: $Label — $FileSystem — OK" -ForegroundColor Green

# ── 2.5 Création des dossiers de base ─────────────────────────
Write-Host "`n[2.4] Création des répertoires de base sur ${DriveLetter}:..." -ForegroundColor Yellow

$folders = @(
    "${DriveLetter}:\Partages"
    "${DriveLetter}:\Partages\IT"
    "${DriveLetter}:\Partages\Commercial"
    "${DriveLetter}:\Partages\RH"
    "${DriveLetter}:\Partages\Direction"
    "${DriveLetter}:\Partages\Commun"
    "${DriveLetter}:\Software"
    "${DriveLetter}:\Backups"
)

foreach ($folder in $folders) {
    if (Test-Path $folder) {
        Write-Host "  $folder — existe déjà" -ForegroundColor Green
    } else {
        New-Item -Path $folder -ItemType Directory -Force | Out-Null
        Write-Host "  $folder — créé" -ForegroundColor Green
    }
}

# ── 2.6 Partage réseau pour le déploiement logiciel ──────────
Write-Host "`n[2.5] Création du partage Software$..." -ForegroundColor Yellow

$share = Get-SmbShare -Name "Software$" -ErrorAction SilentlyContinue
if ($share) {
    Write-Host "  Partage Software$ existe déjà — SKIP" -ForegroundColor Green
} else {
    New-SmbShare -Name "Software$" -Path "${DriveLetter}:\Software" `
                 -FullAccess "HYGIE31\Domain Admins" `
                 -ReadAccess "HYGIE31\Domain Users" `
                 -Description "Partage de déploiement logiciel"
    Write-Host "  Partage Software$ créé — OK" -ForegroundColor Green
}

Write-Host "`n=== Fin de l'étape 2 ===" -ForegroundColor Cyan
