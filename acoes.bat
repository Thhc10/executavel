@echo off
set "OUT=%USERPROFILE%\Desktop\diag_sys_audit.txt"

echo === INICIO DA COLETA DE RECONHECIMENTO (SIMULACAO TABLETOP) === > "%OUT%"
echo Data/Hora: %DATE% %TIME% >> "%OUT%"
echo Hostname: %COMPUTERNAME% | Usuario: %USERNAME% | Dominio: %USERDOMAIN% >> "%OUT%"
echo ================================================================ >> "%OUT%"
echo. >> "%OUT%"

echo [+] WHOAMI /ALL >> "%OUT%"
whoami /all >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

echo [+] IPCONFIG /ALL >> "%OUT%"
ipconfig /all >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

echo [+] NET USER /DOMAIN >> "%OUT%"
net user /domain >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

echo [+] NET LOCALGROUP ADMINISTRATORS >> "%OUT%"
net localgroup administrators >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

echo [+] SYSTEMINFO (OS e Dominio) >> "%OUT%"
systeminfo | findstr /B /C:"OS" /C:"Domain" >> "%OUT%" 2>&1
echo ---------------------------------------------------------------- >> "%OUT%"

exit /b 0
