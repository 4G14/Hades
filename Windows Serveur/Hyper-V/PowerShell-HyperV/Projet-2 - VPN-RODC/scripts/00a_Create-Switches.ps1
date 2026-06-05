# ============================================================
#  00a_Create-Switches.ps1
#  Crée les switches virtuels Hyper-V depuis un fichier CSV.
#  S'exécute LOCALEMENT sur l'hôte Hyper-V (via Invoke-Command)
# ============================================================

param(
    [string]$CsvPath = "C:\HYPER-V\Switches.csv"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function New-SwitchIfAbsent {
    param([string]$Name, [string]$Type, [string]$NIC = "", [bool]$AllowMgmt = $false)

    if (Get-VMSwitch -Name $Name -ErrorAction SilentlyContinue) {
        Write-Host "  [SKIP] '$Name' existe déjà." -ForegroundColor Yellow
        return
    }

    switch ($Type) {
        "Private"  { New-VMSwitch -Name $Name -SwitchType Private | Out-Null }
        "Internal" { New-VMSwitch -Name $Name -SwitchType Internal | Out-Null }
        "External" {
            $params = @{ Name = $Name; SwitchType = "External"; NetAdapterName = $NIC; AllowManagementOS = $AllowMgmt }
            New-VMSwitch @params | Out-Null
        }
    }
    Write-Host "  [OK] Switch '$Name' ($Type) créé." -ForegroundColor Green
}

Write-Host "`n=== Création des switches virtuels depuis $CsvPath ===" -ForegroundColor Cyan

if (-not (Test-Path $CsvPath)) {
    throw "CSV introuvable : $CsvPath"
}

$switches = Import-Csv -Path $CsvPath

foreach ($sw in $switches) {
    $allowMgmt = if ($sw.AllowManagementOS -eq "true") { $true } else { $false }
    New-SwitchIfAbsent -Name $sw.SwitchName -Type $sw.SwitchType -NIC $sw.NetAdapterName -AllowMgmt $allowMgmt
}

Write-Host "`n--- Résultat ---" -ForegroundColor Cyan
Get-VMSwitch | Select-Object Name, SwitchType | Format-Table -AutoSize
