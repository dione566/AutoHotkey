@echo off
setlocal
set "PASTA=C:\Zepetto\Z-Launcher(BR)"
set "EXE=%PASTA%\ZLauncher.exe"

title Corrigir Z Launcher - Defender

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo Solicitando permissoes de administrador...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

echo.
echo === Corrigir Z Launcher ===
echo.
echo Adicionando exclusoes no Microsoft Defender...

powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-MpPreference -ExclusionPath '%PASTA%' -ErrorAction SilentlyContinue; Add-MpPreference -ExclusionProcess 'ZLauncher.exe' -ErrorAction SilentlyContinue; $p = Get-MpPreference; Write-Host ''; Write-Host 'Exclusoes de pasta:'; $p.ExclusionPath; Write-Host 'Exclusoes de processo:'; $p.ExclusionProcess; Write-Host ''"

echo.
if exist "%EXE%" (
  echo Iniciando o Z Launcher...
  start "" "%EXE%"
) else (
  echo AVISO: %EXE% nao encontrado.
  echo Restaure o arquivo pelo Historico de Protecao do Defender.
)

echo.
echo Se o launcher ainda falhar, abra Seguranca do Windows ^
      Historic de Protecao e escolha "Permitir no dispositivo" ^
      para a entrada Trojan:Win32/Yomal!rfn do ZLauncher.exe.
echo.
pause
endlocal
