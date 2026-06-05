@echo off
REM ============================================================
REM  Fix-Encoding.cmd — Convertit tous les scripts en UTF-8 BOM
REM  A executer UNE SEULE FOIS apres git clone sur Windows Server.
REM  Compatible CMD (pas de caracteres speciaux ici).
REM ============================================================

echo.
echo === Conversion des fichiers en UTF-8 BOM ===
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Get-ChildItem -Path '%~dp0' -Recurse -Include *.ps1,*.csv | ForEach-Object { $c = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8); [IO.File]::WriteAllText($_.FullName, $c, (New-Object Text.UTF8Encoding $true)); Write-Host '[OK]' $_.Name }"

echo.
echo === Conversion terminee ===
echo Vous pouvez maintenant executer : .\Push-ToLab.ps1
echo.
pause
