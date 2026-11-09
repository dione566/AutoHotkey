@echo off
:: Verifica se o script está sendo executado como Administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Solicitando privilegios de Administrador...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo Reiniciando o driver de video...
echo A tela vai piscar por alguns segundos.

:: Desativa e reativa o adaptador de video do sistema
powershell -Command "Get-PnpDevice -Class Display | Disable-PnpDevice -Confirm:$false; Start-Sleep -Seconds 3; Get-PnpDevice -Class Display | Enable-PnpDevice -Confirm:$false"

echo Feito! Driver reiniciado com sucesso.
timeout /t 3 >nul
exit