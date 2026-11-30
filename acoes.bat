@echo off
set "DESKTOP_DIR=%USERPROFILE%\Desktop"
if exist "%USERPROFILE%\OneDrive\Desktop" set "DESKTOP_DIR=%USERPROFILE%\OneDrive\Desktop"
set "OUT=%DESKTOP_DIR%\diag_sys_audit.txt"

echo === INICIO DA COLETA DE RECONHECIMENTO (SIMULACAO TABLETOP) === > "%OUT%"
echo Data/Hora: %DATE% %TIME% >> "%OUT%"
echo Hostname: %COMPUTERNAME% - Usuario: %USERNAME% - Dominio: %USERDOMAIN% >> "%OUT%"
echo ================================================================ >> "%OUT%"
echo. >> "%OUT%"

echo [+] IDENTIDADE E PRIVILEGIOS (WHOAMI /ALL) >> "%OUT%"
whoami /all >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"
echo. >> "%OUT%"

echo [+] CONFIGURACAO DE REDE (IPCONFIG /ALL) >> "%OUT%"
ipconfig /all >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"
echo. >> "%OUT%"

echo [+] ADMINISTRADORES LOCAIS (NET LOCALGROUP ADMINISTRATORS) >> "%OUT%"
net localgroup administrators >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"
echo. >> "%OUT%"

echo [+] USUARIOS LOCAIS (NET USER) >> "%OUT%"
net user >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

start notepad.exe "%OUT%"
exit /b 0
