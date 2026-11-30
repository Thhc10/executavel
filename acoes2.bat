@echo off
set "DESKTOP_DIR=%USERPROFILE%\Desktop"
if exist "%USERPROFILE%\OneDrive\Desktop" set "DESKTOP_DIR=%USERPROFILE%\OneDrive\Desktop"
set "OUT=%DESKTOP_DIR%\diag_sys_audit.txt"

echo === INICIO DA COLETA E VARREDURA DE REDE (DISCOVERY) === > "%OUT%"
echo Data/Hora: %DATE% %TIME% >> "%OUT%"
echo Hostname: %COMPUTERNAME% - Usuario: %USERNAME% - Dominio: %USERDOMAIN% >> "%OUT%"
echo ======================================================== >> "%OUT%"
echo. >> "%OUT%"

echo [+] 1. IDENTIDADE E PRIVILEGIOS (WHOAMI /ALL) >> "%OUT%"
whoami /all >> "%OUT%" 2>&1
echo -------------------------------------------------------- >> "%OUT%"

echo [+] 2. CONFIGURACAO DE REDE E TABELA ARP >> "%OUT%"
ipconfig /all >> "%OUT%" 2>&1
arp -a >> "%OUT%" 2>&1
echo -------------------------------------------------------- >> "%OUT%"

echo [+] 3. ENUMERACAO DE AD E ADMINISTRADORES >> "%OUT%"
net localgroup administrators >> "%OUT%" 2>&1
net group "Domain Admins" /domain >> "%OUT%" 2>&1
nltest /dclist:%USERDOMAIN% >> "%OUT%" 2>&1
echo -------------------------------------------------------- >> "%OUT%"

echo [+] 4. PROCESSOS E SERVICOS ATIVOS (EDR / AV CHECK) >> "%OUT%"
tasklist /svc >> "%OUT%" 2>&1
echo -------------------------------------------------------- >> "%OUT%"

echo [+] 5. VARREDURA DE PORTAS NA SUB-REDE (POWERSHELL PORT SCAN) >> "%OUT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$subnet = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike '*Loopback*' -and $_.IPAddress -notlike '169.254.*'} | Select-Object -First 1).IPAddress -replace '\.\d+$',''; $ports = 22,80,135,443,445,1433,3389,5985; 1..20 | ForEach-Object { $ip = \"$subnet.$_\"; foreach ($p in $ports) { $t = New-Object System.Net.Sockets.TcpClient; $c = $t.BeginConnect($ip, $p, $null, $null); if ($c.AsyncWaitHandle.WaitOne(100, $false)) { \"[ABERTA] $ip : $p\"; $t.EndConnect($c) }; $t.Close() } }" >> "%OUT%" 2>&1
echo -------------------------------------------------------- >> "%OUT%"

start notepad.exe "%OUT%"
exit /b 0
