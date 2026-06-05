# ============================================================
# Vérification rapide de windows_exporter
# ============================================================

param([int]$Port = 9182)

Write-Host "`n=== État de windows_exporter ===" -ForegroundColor Cyan

# Service
$svc = Get-Service -Name "windows_exporter" -ErrorAction SilentlyContinue
if ($svc) {
    $color = if ($svc.Status -eq "Running") { "Green" } else { "Red" }
    Write-Host "  Service : $($svc.Status)" -ForegroundColor $color
} else {
    Write-Host "  Service : NON INSTALLÉ" -ForegroundColor Red
    exit 1
}

# Port
$listening = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
if ($listening) {
    Write-Host "  Port $Port : en écoute" -ForegroundColor Green
} else {
    Write-Host "  Port $Port : NON en écoute" -ForegroundColor Red
}

# Endpoint /metrics
try {
    $resp = Invoke-WebRequest -Uri "http://localhost:$Port/metrics" -UseBasicParsing -TimeoutSec 5
    $lineCount = ($resp.Content -split "`n").Count
    Write-Host "  Endpoint /metrics : OK ($lineCount lignes)" -ForegroundColor Green
} catch {
    Write-Host "  Endpoint /metrics : ERREUR — $($_.Exception.Message)" -ForegroundColor Red
}

# Collecteurs actifs
try {
    $resp = Invoke-WebRequest -Uri "http://localhost:$Port/" -UseBasicParsing -TimeoutSec 5
    Write-Host "`n  Collecteurs détectés dans la page d'accueil :" -ForegroundColor White
    $resp.Content | Select-String -Pattern "Collector \w+" | ForEach-Object {
        Write-Host "    $_" -ForegroundColor Gray
    }
} catch {}

Write-Host ""
