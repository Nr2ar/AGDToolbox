@echo off                           
prompt $$ 
chcp 65001
mode con: cols=120 lines=50
setlocal enableextensions enabledelayedexpansion

rem Definir variables
set AGDToolbox-URL=https://ping.webhop.org:8889/Sistemas/ToolBOX
set curl=curl.exe -k -H "Cache-Control: no-cache, no-store" --insecure --remote-name
set ftp1=ftp://live
set ftp2=SoyLive
set ftp3=ftp.nr2.com
set ftp=%ftp1%:%ftp2%666@%ftp3%.ar:43321


rem Borrar rastros de getadmin
del /s /q "%TEMP%\%~n0.vbs" > NUL 2>&1

REM Quien soy?
for /f %%a in ('whoami') do set "whoami=%%a"

REM Que version soy?
for %%F in ("%~f0") do set "fileSize=%%~zF"

REM Guardar Parametros
set AGD-Params=%*
cls

Title AGD Toolbox - %whoami% - Version %fileSize%

echo AGD Toolbox - v%fileSize%
echo -------------------- %*
echo.


if %~n0 == AGD-Toolbox goto install

:updated
if %~n0 == AGD-update (
  FOR /F "usebackq" %%A IN ('%windir%\AGD-update.cmd') DO set new-size=%%~zA
  reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Uninstall\AGD Toolbox" /v DisplayName /d "AGD Toolbox" /f >NUL
  reg add "HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Uninstall\AGD Toolbox" /v DisplayVersion /d "%fileSize%" /f >NUL

	move /Y "%~dp0AGD-update.cmd" "%~dp0AGD.cmd" > NUL

  if !new-size! EQU %fileSize% (
    echo Toolbox v%fileSize%: No hay actualización disponible
  ) else (
	  echo Toolbox v!new-size! actualizado de versión v%fileSize%
  )

	echo.
  timeout 5
	exit
	exit
)


REM ============================================================================
REM ============       PARAMETROS              =================================
REM ============================================================================

:parse
IF "%~1"=="" GOTO eof
IF "%~1"=="admin" set AGD-admin=yes
IF "%~1"=="sched" goto %~1

IF "%~1"=="help" goto %~1
IF "%~1"=="update" goto %~1
IF "%~1"=="install" goto %~1
IF "%~1"=="ip" goto %~1
IF "%~1"=="total" goto %~1
IF "%~1"=="reteam" goto %~1
IF "%~1"=="spooler" goto %~1
IF "%~1"=="printers" goto %~1
IF "%~1"=="pesadilla" goto %~1
IF "%~1"=="hamachi" goto %~1
IF "%~1"=="activatrix" goto %~1
IF "%~1"=="activatrix-auto" goto %~1
IF "%~1"=="truesoftland" goto %~1
IF "%~1"=="confianza" goto %~1
IF "%~1"=="cleanup" goto %~1
IF "%~1"=="evento-poweroff" goto %~1
IF "%~1"=="evento-memtest" goto %~1
IF "%~1"=="internet" goto %~1
IF "%~1"=="onedrive" goto %~1
IF "%~1"=="nosleep" goto %~1
IF "%~1"=="updatewin" goto %~1
IF "%~1"=="fusionator" goto %~1
IF "%~1"=="King11-Install" goto %~1
IF "%~1"=="King11-Install-Fusionator" goto %~1
IF "%~1"=="King11-Apps" goto %~1
IF "%~1"=="King11-Driverpack" goto %~1
IF "%~1"=="King11-postDriverpack" goto %~1
IF "%~1"=="anydesk" goto %~1
IF "%~1"=="red-privada" goto %~1
IF "%~1"=="boot" goto %~1
IF "%~1"=="boot-bios" goto %~1


:next
SHIFT
goto parse
:endparse
REM ready for action!


REM //ANCHOR - Help
:help
echo  * AYUDA *
echo.

 echo  _________  ________  ________  ___       ________  ________     ___    ___ 
 echo ^|\___   ___\\   __  \^|\   __  \^|\  \     ^|\   __  \^|\   __  \   ^|\  \  /  /^|
 echo \^|___ \  \_\ \  \^|\  \ \  \^|\  \ \  \    \ \  \^|\ /\ \  \^|\  \  \ \  \/  / /
 echo      \ \  \ \ \  \\\  \ \  \\\  \ \  \    \ \   __  \ \  \\\  \  \ \    / / 
 echo       \ \  \ \ \  \\\  \ \  \\\  \ \  \____\ \  \^|\  \ \  \\\  \  /     \/  
 echo        \ \__\ \ \_______\ \_______\ \_______\ \_______\ \_______\/  /\   \  
 echo         \^|__^|  \^|_______^|\^|_______^|\^|_______^|\^|_______^|\^|_______/__/ /\ __\ 
 echo                                                                 ^|__^|/ \^|__^| 

echo.
echo    ip: Muestra información de red y Windows
echo    internet: Prueba de conexion y velocidad de internet
echo    total: Instalar Total Commander
echo    reteam: re/Instalacion de Teamviewer
echo    spooler: Vacía cola de impresión
echo    printers: Abre impresoras en Windows 11
echo    pesadilla: Parche PrintNightmare
echo    hamachi: Intenta corregir Hamachi
echo    activatrix / activatrix-auto: Reactiva Windows / Windows y Office automáticamente
echo    confianza: Repara relación de confianza con dominio
echo    updatewin: Instala todas las actualizaciones y reinicia
echo    cleanup: Limpieza del Almacen de Componentes con DISM
echo    evento-poweroff: Log de apagados forzosos de Windows
echo    nosleep: Previene que el equipo se suspenda por inactividad
echo    fusionator tag: Fusiona y renombra Windows con ID de GLPI
echo    anydesk: Instala AnyDesk
echo    red-privada: Establece todas las redes conectadas como privadas
echo    boot / boot-bios: Reinicia en el menu de booteo / BIOS
echo.
echo    install: Instala AGD Toolbox
echo    update: Fuerza una actualización
echo    help: Esta ayuda
echo.
pause

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Update
:update
echo * Forzar actualización

goto install-update

exit
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Install
:install
echo * Instalar AGD Toolbox

:install-update

call :getadmin

for /f "tokens=1 delims= " %%a in ('time.exe /t') do set current_time=%%a

echo.
echo  - Creando tareas programadas...
schtasks /create /ru SYSTEM /sc DAILY /mo 1 /st %current_time:~0,-1%0 /tn "AGD\AGDToolbox_update" /tr "curl.exe -k -L -Lo "%windir%\AGD.cmd" http://tool.agdseguridad.com.ar" /it /F
schtasks /create /ru SYSTEM /sc DAILY /mo 1 /st %current_time:~0,-1%1 /tn "AGD\AGDToolbox" /tr "'%windir%\AGD.cmd' sched" /it /F

echo.
echo  - Aplicando parches...
rem Parche anti-molestia al abrir .rdp Windows 11
reg add "HKLM\Software\Policies\Microsoft\Windows NT\Terminal Services\Client" /v RedirectionWarningDialogVersion /t REG_DWORD /d 1 /f

echo.c
echo  - Descargando actualizacion...
curl.exe --fail --insecure -H "Cache-Control: no-cache, no-store" -L -o "%windir%\AGD-update.cmd" http://tool.agdseguridad.com.ar

rem Verificar si el archivo fue descargado correctamente
    if not exist "%windir%\AGD-update.cmd" (
        echo     - Error al descargar - archivo no encontrado
        set "download_failed=1"
        timeout 5
        exit
    )

rem Error si el archivo es demasiado pequeño
    for %%A in ("%windir%\AGD-update.cmd") do if %%~zA lss 20000 (
        echo     - Error al descargar - archivo vacío
        timeout 5
        del "%windir%\AGD-update.cmd"
        set "download_failed=1"
        exit
    )


if exist "%windir%\speedtest.exe" (
  for /f "tokens=2 delims=: " %%a in ('curl -sI https://ping.webhop.org:8889/Sistemas/ToolBOX/speedtest.exe1 ^| findstr /I "Content-Length"') do set speedtest-remoto=%%a
  for %%A in ("%windir%\speedtest.exe") do set speedtest-local=%%~zA

  if "%speedtest-remoto%"=="%speedtest-local%" (
    rem Mismo tamano
    set speedtest-descargar=no
    ) else (
    rem Distinto tamano
    set speedtest-descargar=si
    )
)

if "%speedtest-descargar%"=="si" (
  del /q "%windir%\speedtest.exe.*"
  curl.exe --insecure -o "%windir%\speedtest.exe" %AGDToolbox-URL%/speedtest.exe1
)


if not defined AGD-Scheduled (
  if exist "%windir%\AGD-update.cmd" (start "AGD Update" "%windir%\AGD-update.cmd")
  exit
  ) ELSE (
  cmd /c move "%windir%\AGD-update.cmd" "%windir%\AGD.cmd" & timeout 5 & exit
  )

exit
exit
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Scheduled Task
:sched

set AGD-Scheduled=yes

echo Soy tarea programada. Me voy a actualizar

goto install-update

rem ------------------------------------------------------------------------------------------



REM //ANCHOR - IP
:ip

for /f "usebackq delims=" %%a in (`powershell -NoLogo -NoProfile -Command "(Get-CimInstance Win32_ComputerSystem).Domain"`) do (
    set "ip_workgroup_domain=%%a"
)

(
for /f "tokens=3 delims= " %%A IN ('reg query HKEY_LOCAL_MACHINE\SOFTWARE\TeamViewer /v ClientID ^| Find "0x"') DO set /A TeamID=%%A
for /f "tokens=3 delims= " %%A IN ('reg query HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\TeamViewer /v ClientID ^| Find "0x"') DO set /A TeamID=%%A
) >nul 2>&1

for /f "tokens=2*" %%a in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\FusionInventory-Agent" /v "tag" 2^>nul ') do (
    set "fusioninventory_tag=%%b"
)

echo  Host: %ip_workgroup_domain% - %whoami%
if defined TeamID (echo  Teamviewer: %TeamID%)
if defined fusioninventory_tag (echo  Fusion: %fusioninventory_tag%)
echo.

ipconfig /all | findstr /v /i /c:"Descrip" /c:"*" /c:"Teredo" | findstr /i /c:"adapt" /c:"Ethernet" /c:"IPv4" /c:"subred" /c:"subnet" /c:"Mask" /c:"Physical" /c:"sica." /c:"Puerta" /c:"Gateway" /c:"192." /c:".0"

echo.
for /f "delims=" %%i in ('curl.exe ifconfig.me 2^>nul') do set "ip_public=%%i"
for /f "tokens=2 delims=: " %%a in ('nslookup %ip_public% 2^>nul ^| findstr /C:"Name:" /C:"Nombre:"') do set "ip_hostname=%%a"

echo IP Publica: %ip_public% - %ip_hostname%

for /f %%A in ('powershell.exe -noprofile -Command "(Get-NetRoute -DestinationPrefix '0.0.0.0/0' | Sort-Object @{Expression = { $_.RouteMetric + $_.ifMetric }} | Select-Object -First 1).NextHop"') do set "internet_GW=%%A"

ping -n 1 %internet_GW% >nul
if errorlevel 1 (
  echo Puerta de enlace %internet_GW% NO responde!
) else (
  echo   - Puerta de enlace %internet_GW% RESPONDE
)

ping -n 1 8.8.8.8 >nul
if errorlevel 1 (
  echo 8.8.8.8 NO responde!
) else (
  echo   - 8.8.8.8 RESPONDE
)

ping -n 1 google.com >nul
if errorlevel 1 (
  echo google.com NO responde!
) else (
  echo   - google.com RESPONDE
)

echo.
echo Buscando Interfaces DESHABILITADAS
set Interfaces_Deshabilitadas=0

for /f "delims=" %%A in ('powershell.exe -noprofile -Command ^
    "Get-NetAdapter | Where-Object { $_.Status -eq 'Disabled' } | Select-Object Name, InterfaceDescription, MacAddress | Format-Table -HideTableHeaders"') do (
    set Interfaces_Deshabilitadas=1
    echo %%A
)

if "%Interfaces_Deshabilitadas%" == "0" echo  - Todas las interfaces habilitadas

echo.

pause

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Total Commander
:total
echo.
echo * Instalación de Total Commander

call :getadmin

%temp:~0,2%
cd "%temp%"

%curl% --ignore-content-length %ftp%/Install/TotalCommanderInstall11.exe

"%temp%\TotalCommanderInstall11.exe"

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - ReTeam
:reteam

echo.
echo * reInstalación de Teamviewer

call :getadmin

%temp:~0,2%
cd "%temp%"

del "TeamViewer_Setup*.exe" >nul 2>&1

echo.
echo   - Descargando...
echo.
%curl% https://agdseguridad.com.ar/tvupdate.exe

echo.
echo   - Deteniendo...
net stop Teamviewer >nul
taskkill /F /FI "IMAGENAME eq Teamviewer*" >nul

echo.
echo   - Creando configuracion...

REM ============================================
REM   Configuracion de Teamviewer en Registro
REM ============================================

reg add "HKCU\SOFTWARE\TeamViewer" /v "SuitedForOnboarding" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "WhatsNewShownVersion" /t REG_SZ /d "17.1.111" /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "IntroShown" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "IntroscreenShownVersion" /t REG_SZ /d "17.1.111 " /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "ColorScheme" /t REG_DWORD /d 2 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "PilotTabWasEnabled" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "CM_ShowTermsOfService" /t REG_DWORD /d 0 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "LastSelectedTabInClassicUI" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "AdvertisingDisabledSettingActive" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "ConfigurationOneUIOptOutDisabled" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "MinimizeToTray" /t REG_DWORD /d 1 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "MainWindowSmallModeActivated" /t REG_DWORD /d 0 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "ShowTaskbarInfoOnMinimize" /t REG_DWORD /d 0 /f>nul
reg add "HKCU\SOFTWARE\TeamViewer" /v "ChangeDynamicPassword" /t REG_DWORD /d 0 /f>nul

reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "Always_Online" /t REG_DWORD /d 1 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "Security_ActivateDirectIn" /t REG_DWORD /d 0 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "EnterpriseUIState" /t REG_BINARY /d "D5 7F F6 6F F1 00 65 30 CA 42 B4 69 AA 5A 0F 1B 64 06 76 B7 2A 95 F9 8E 59 EE A2 73 D6 1B 34 A0" /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "MultiUserSupport" /t REG_DWORD /d 0 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "TeamViewerTermsOfUseAccepted" /t REG_DWORD /d 1 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "1EAutoActivationState" /t REG_DWORD /d 3 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "RemoteManagementServicesAutoInstallationActive" /t REG_DWORD /d 1 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "AutoServiceInstallationCoreActive" /t REG_DWORD /d 1 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "Security_PasswordStrength" /t REG_DWORD /d 1 /f>nul
reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer" /v "ACFullAccessOnLoginScreen" /t REG_DWORD /d 1 /f>nul

reg add "HKLM\SOFTWARE\Wow6432Node\TeamViewer\DefaultSettings" /v "Autostart_GUI" /t REG_DWORD /d 1 /f>nul

echo.
echo   - Instalando...
start /wait "Team" "%temp%\tvupdate.exe" /S

timeout 5 >nul
net stop teamviewer
echo.
echo   - Iniciando...

if exist "c:\Program Files (x86)\TeamViewer\TeamViewer.exe" (
    echo Team x86
    start "Team" "c:\Program Files (x86)\TeamViewer\TeamViewer.exe"
) else (
    echo Team x64
    start "Team" "c:\Program Files\TeamViewer\TeamViewer.exe"
)

timeout 5 >nul
net start Teamviewer

if "%King11-Install%" == "SI" exit /b

echo.
echo Verificando ID de Teamviewer...

:TeamID

for /f "tokens=3 delims= " %%A IN ('reg query HKEY_LOCAL_MACHINE\SOFTWARE\TeamViewer /v ClientID ^| Find "0x"') DO set /A TeamID=%%A >nul
for /f "tokens=3 delims= " %%A IN ('reg query HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\TeamViewer /v ClientID ^| Find "0x"') DO set /A TeamID=%%A >nul

cls
echo ======= Teamviewer ID ========
echo.

if defined TeamID (

    echo           %TeamID%

    ) else (
    ping 127.0.0.1 -n 3 >nul 2>&1
    goto TeamID

    )

goto next
rem ------------------------------------------------------------------------------------------

REM //ANCHOR - Spooler
:spooler

echo.
echo * Vaciar cola de impresión

call :getadmin

net stop spooler

del /s /q "%windir%\system32\spool\printers\*.*"

net start spooler

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Printers
:printers

explorer.exe shell:::{A8A91A66-3A7D-4424-8D24-04E180695C7A}


goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Pesadilla
:pesadilla

echo.
echo * Parche PrintNightmare

call :getadmin

reg add HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides /v 713073804 /t REG_DWORD /d 0 /f
reg add HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides /v 1921033356 /t REG_DWORD /d 0 /f
reg add HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides /v 3598754956 /t REG_DWORD /d 0 /f
reg add "HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint" /v RestrictDriverInstallationToAdministrators /t REG_DWORD /d 0 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Print" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f

rem Windows 11 22H2 "RPC over named pipes"
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcUseNamedPipeProtocol /t REG_DWORD /d 1 /f
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v RpcProtocols /t REG_DWORD /d 0x7 /f

rem Noviembre 2025
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC" /v ForceKerberosForRpc /t REG_DWORD /d 1 /f

echo.
echo Reiniciar

goto next
rem ------------------------------------------------------------------------------------------



REM //ANCHOR - Hamachi
:Hamachi

echo.
echo * Reiniciando Hamachi

call :getadmin

net stop Hamachi2Svc

netsh interface set interface "Hamachi" enable

net start Hamachi2Svc

cd "%temp%"

%curl% https://secure.logmein.com/hamachi.msi

hamachi.msi /passive

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - Activatrix
:Activatrix

echo.
echo * Activatrix

call :getadmin

echo  * Desactivar Antivirus antes de continuar *
echo.

start windowsdefender://threatsettings/

cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "icen"
cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "Noti"
cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "Error"

%temp:~0,2%
cd "%temp%"

pause

rem Antes
rem %curl% https://raw.githubusercontent.com/massgravel/Microsoft-Activation-Scripts/refs/heads/master/MAS/All-In-One-Version-KL/MAS_AIO.cmd

rem Ahora
powershell.exe -noprofile -Command "iex (curl.exe -s --doh-url https://1.1.1.1/dns-query https://get.activated.win | Out-String)"


start /b "MAS_AIO" "%temp%\MAS_AIO.cmd"

goto next


REM Todo lo siguiente es viejo
REM --------------------------
set Windows 10 Pro=W269N-WFGWX-YVC9B-4J6C9-T83GX
set Windows 10 Home=TX9XD-98N7V-6WMQ6-BX7FG-H8Q99
set Windows 10 Enterprise LTSC 2019=M7XTQ-FN8P6-TTKYV-9D4CC-J462D
set Windows 10 Pro for Workstations=NRG8B-VKK3Q-CXVCJ-9G2XF-6Q84J

set Windows 7 Professional=FJ82H-XT6CR-J8D7P-XQJJ2-GPDD4
set Windows 7 Ultimate=RHTBY-VWY6D-QJRJ9-JGQ3X-Q2289

set Windows Server 2008 Standard=TM24T-X9RMF-VWXK6-X8JC9-BFGM2
set Windows Server 2008 Entreprise=YQGMW-MPWTJ-34KDK-48M3W-X4Q6V
set Windows Server 2008 Datacenter=7M67G-PC374-GR742-YH8V4-TCBY3
set Windows Server 2008 R2 Standard=YC6KT-GKW9T-YTKYR-T4X34-R7VHC
set Windows Server 2008 R2 Enterprise=489J6-VHDMP-X63PK-3K798-CPX3Y
set Windows Server 2008 R2 Datacenter=74YFP-3QFB3-KQT8W-PMXWJ-7M648
set Windows Server 2012 Standard=XC9B7-NBPP2-83J2H-RHMBY-92BT4
set Windows Server 2012 Datacenter=48HP8-DN98B-MYWDG-T2DCC-8W83P
set Windows Server 2012 R2 Standard=D2N9P-3P6X9-2R39C-7RTCD-MDVJX
set Windows Server 2012 R2 Datacenter=W3GGN-FT8W3-Y4M27-J84CP-Q3VJ9
set Windows 8.1 Pro=GCRJD-8NW9H-F2CDX-CCM8D-9D6T9
set Windows Server 2016 Datacenter=CB7KF-BWN84-R7R2Y-793K2-8XDDG
set Windows Server 2016 Standard=WC2BQ-8NRM3-FDDYY-2BFGV-KHKQY
set Windows Server 2016 Essentials=JCKRF-N37P4-C2D82-9YXRT-4M63B
set Windows Server 2019 Standard=N69G4-B89J2-4G8F4-WWYCC-J464C
set Windows Server 2019 Datacenter=WMDGN-G9PQG-XVVXX-R3X43-63DFG
set Windows Server 2022 Standard=VDYBN-27WPP-V4HQT-9VMD4-VMK7H
set Windows Server 2022 Datacenter=WX4NM-KYWYW-QJJR4-XV3QB-6VM33
set Windows Server 2022 Datacenter Azure Edition=NTBV8-9K7Q8-V27C6-M2BTV-KHMXV
set Windows Server 2025 Standard=TVRH6-WHNXV-R9WG3-9XRFY-MY832
set Windows Server 2025 Datacenter=D764K-2NDRG-47T6Q-P8T8W-YP6DF
set Windows Server 2025 Azure Edition=XGN3F-F394H-FD2MY-PP6FD-8MCRC

echo  - Verificando version de Windows...

for /f "tokens=3*" %%i IN ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ProductName ^| Find "ProductName"') DO set OSVersion=%%i %%j

if "!%OSVersion%!"=="" (
    cls
    echo AGD Activatrix
    echo --------------
    color CF
    echo.
    echo %OSVersion%
    echo.
    echo No soportado [reportar a Nicolas]
    echo.
    pause
    exit /b
)

echo.
echo  - Activando %OSVersion%
echo    - Configurando servidor KMS
start /b /wait cscript //nologo "%systemroot%\system32\slmgr.vbs" /skms kms8.msguides.com >nul 2>&1

echo    - Cargando numero de serie
start /b /wait cscript //nologo "%systemroot%\system32\slmgr.vbs" /ipk %OSVersion% >nul 2>&1

echo    - Activando Windows
start /b /wait cscript //nologo "%systemroot%\system32\slmgr.vbs" /ato >nul 2>&1


echo.
echo  - Resultado:
echo.
cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "icen"
cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "Noti"
if %ERRORLEVEL% EQU 0 goto Activatrix-GetActivated
cscript //nologo "%systemroot%\system32\slmgr.vbs" /dli 2>nul | find "Error"
if %ERRORLEVEL% EQU 0 goto Activatrix-GetActivated

goto next
  
:Activatrix-GetActivated
echo.
echo    - Abriendo MassGrave
echo        Seleccionar opcion 1

powershell.exe -NonInteractive -Command "irm %AGDToolbox-URL%/get.activated.win.ps1 | iex"


goto next
rem ------------------------------------------------------------------------------------------

REM //ANCHOR - Activatrix-auto
:activatrix-auto

echo.
echo * Activatrix Automático

call :getadmin

echo  * Desactivar Antivirus antes de continuar *
echo.

start windowsdefender://threatsettings/

%temp:~0,2%
cd "%temp%"

pause

start /b /wait "Activar" powershell -NoProfile -NoLogo -Command "& ([ScriptBlock]::Create((curl.exe -s --doh-url https://1.1.1.1/dns-query https://get.activated.win | Out-String))) /HWID /Ohook"

goto next

REM //ANCHOR - trueSoftland
:trueSoftland

echo.
echo * True: Softland

call :GetAdmin

\\qtrue-files.quimicatrue.com.ar\AGD$\Softland\unSoftland.exe

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - confianza
:confianza

echo.
echo * Confianza

call :GetAdmin

powershell.exe -command "Test-ComputerSecureChannel -Repair -Server qtrue-dc1.quimicatrue.com.ar -Credential quimicatrue.com.ar\ -Verbose"

timeout 5

goto next

 REM LO SIGUIENTE NO VA POR AHORA HASTA QUE LO HAGA FUNCIONAR

:: Get the domain controller (DC1) using nltest
for /f "tokens=2 delims=:" %%i in ('nltest /dsgetdc:%userdomain% ^| findstr /i "DC:"') do (
    set DC=%%i
    goto :DC_FOUND
)

:DC_FOUND
:: Remove leading \\ from the DC variable
set "DC=%DC:\\=%"
:: Get the fully qualified domain name (FQDN) from environment variable
set FQDN=%USERDNSDOMAIN%

:: Combine the FQDN and username for credentials
set CREDENTIAL=%FQDN%\

:: Run the original PowerShell command with dynamic variables
powershell.exe -command "Test-ComputerSecureChannel -Repair -Server %DC%.%FQDN% -Credential %CREDENTIAL% -Verbose"

timeout 5

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - cleanup
:cleanup

echo.
echo * DISM Cleanup

call :GetAdmin

:: Get the start time using PowerShell
for /f %%I in ('powershell -command "Get-Date -Format HH:mm:ss"') do set StartTime=%%I

:: Get the initial size of WinSxS folder in GB (before cleanup) using PowerShell
for /f %%I in ('powershell -command "(Get-ChildItem '%Windir%\WinSXS' -Recurse | Measure-Object -Property Length -Sum).Sum / 1GB -as [int]"') do set InitialSizeGB=%%I
echo.
echo   - Tamaño inicial de WinSxS: %InitialSizeGB% GB

:: Run DISM Cleanup
start /wait dism.exe /online /Cleanup-Image /StartComponentCleanup

if %ERRORLEVEL% NEQ 0 (
        echo.
        echo    - DISM falló. Reiniciar Windows antes de continuar.
        echo.
        pause
)

start /wait dism.exe /online /Cleanup-Image /StartComponentCleanup /ResetBase

start /wait dism.exe /online /Cleanup-Image /SPSuperseded

:: Get the final size of WinSxS folder in GB (after cleanup) using PowerShell
for /f %%I in ('powershell -command "(Get-ChildItem '%Windir%\WinSXS' -Recurse | Measure-Object -Property Length -Sum).Sum / 1GB -as [int]"') do set FinalSizeGB=%%I
echo.
echo   - Tamaño final de WinSxS: %FinalSizeGB% GB

:: Calculate space gained
set /a SpaceGainedGB=%InitialSizeGB%-%FinalSizeGB%
echo.
echo   - Espacio recuperado: %SpaceGainedGB% GB

:: Get the end time using PowerShell
for /f %%I in ('powershell -command "Get-Date -Format HH:mm:ss"') do set EndTime=%%I

:: Calculate time taken for cleanup using PowerShell
for /f %%I in ('powershell -command "(New-TimeSpan -Start (Get-Date '%StartTime%') -End (Get-Date '%EndTime%')).ToString()"') do set ElapsedTime=%%I
echo.
echo   - Tiempo total: %ElapsedTime%

goto next
rem ------------------------------------------------------------------------------------------



REM //ANCHOR - evento-poweroff
:evento-poweroff

echo.
echo * Evento: Poweroff

call :GetAdmin

powershell.exe -noprofile -Command "Get-WinEvent -FilterHashtable @{LogName='System'; Id=@(6008)} | Select-Object TimeCreated, Message | Sort-Object TimeCreated | Format-Table -AutoSize"
powershell.exe -noprofile -Command "Get-WinEvent -FilterHashtable @{LogName='System'; Id=@(6008)} | Select-Object TimeCreated, Message | Sort-Object TimeCreated | Format-Table -AutoSize" | clip

echo.
echo  (informacion copiada al portapapeles)
pause

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - evento-memtest
:evento-memtest

echo.
echo * Evento: Memtest

call :GetAdmin

powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -MaxEvents 1 | Select-Object TimeCreated,Message"
powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -MaxEvents 1 | Select-Object TimeCreated,Message" | clip

echo.
echo  (informacion copiada al portapapeles)
pause

goto next
rem ------------------------------------------------------------------------------------------



REM //ANCHOR - internet
:internet

echo.
echo * Prueba de internet

for /f %%A in ('powershell.exe -noprofile -Command "(Get-NetRoute -DestinationPrefix '0.0.0.0/0' | Sort-Object @{Expression = { $_.RouteMetric + $_.ifMetric }} | Select-Object -First 1).NextHop"') do set "internet_GW=%%A"

echo.
echo - Puerta de enlace: %internet_GW%
ping -n 1 %internet_GW% >nul
if errorlevel 1 (
  echo Puerta de enlace NO responde!
  pause
) else (
  echo   - Puerta de enlace RESPONDE
)

ping -n 1 8.8.8.8 >nul
if errorlevel 1 (
  echo 8.8.8.8 NO responde!
  pause
) else (
  echo   - 8.8.8.8 RESPONDE
)

ping -n 1 google.com >nul
if errorlevel 1 (
  echo google.com NO responde!
  pause
) else (
  echo   - google.com RESPONDE
)

"%windir%\speedtest.exe" --accept-license --accept-gdpr

echo.
pause


goto next
rem ------------------------------------------------------------------------------------------



REM //ANCHOR - nosleep
:nosleep

echo.

:: Animación tipo burbuja
set frame[0]=.  
set frame[1]=o  
set frame[2]=O  
set frame[3]=o  

set i=0

:nosleeploop
    :: Mantener el sistema despierto usando SetThreadExecutionState correctamente
    powershell -command "Add-Type '[DllImport(\"kernel32.dll\")] public static extern bool SetThreadExecutionState(uint esFlags);' -Name NativeMethods -Namespace Power; [Power.NativeMethods]::SetThreadExecutionState(0x80000003)" >nul

    :: Mostrar animación visual
    set /a index=i %% 4
    set "char=!frame[%index%]!"
    <nul set /p= Evitando suspension... !char!
    timeout /t 1 >nul
    <nul set /p= [1000D

    set /a i+=1
goto nosleeploop

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - updatewin
:updatewin

call :GetAdmin

powershell.exe -noprofile -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; if (-not (Get-PackageProvider -Name NuGet -ErrorAction SilentlyContinue)) { Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force }; Set-PSRepository -Name "PSGallery" -InstallationPolicy Trusted; Install-Module -Name PSWindowsUpdate -Force; Import-Module PSWindowsUpdate -Force; Get-WindowsUpdate -AcceptAll -Install -AutoReboot"

goto next
rem ------------------------------------------------------------------------------------------


REM //ANCHOR - OneDrive
:onedrive

echo.
echo * True OneDrive
echo.

reg add HKCU\SOFTWARE\Microsoft\OneDrive /v EnableADAL /t REG_DWORD /d 2 /f>nul
reg add HKCU\SOFTWARE\Microsoft\OneDrive /v DisableTutorial /t REG_DWORD /d 1 /f>nul

call :GetAdmin

md %SystemDrive%\Temp>nul
echo @echo off>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo echo * Configurando OneDrive...>>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo start /wait "OneDrive" "%programfiles%\Microsoft OneDrive\OneDrive.exe" /configurepolicies "{\"FilesOnDemandEnabled\":true,\"KnownFolderMoveEnabled\":true,\"KnownFolders\":[{\"Name\":\"Desktop\",\"Target\":\"OneDrive\"},{\"Name\":\"Documents\",\"Target\":\"OneDrive\"}]}">>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo echo * Iniciando OneDrive...>>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo start /wait "OneDrive" "%programfiles%\Microsoft OneDrive\OneDrive.exe" /configure_business:1cb825b4-4e95-4194-b9a2-dd4a70edb1aa>>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo explorer.exe odopen://launch>>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo del "%SystemDrive%\Temp\Configurar OneDrive.cmd">>"%SystemDrive%\Temp\Configurar OneDrive.cmd"
echo exit>>"%SystemDrive%\Temp\Configurar OneDrive.cmd"

echo   - Descargando OneDrive...
%curl% https://oneclient.sfx.ms/Win/Installers/24.161.0811.0001/amd64/OneDriveSetup.exe

echo.
echo   - Instalando...
start /wait OneDriveSetup.exe /silent /allusers
del OneDriveSetup.exe

echo   - Iniciando...
start /wait explorer.exe "%SystemDrive%\Temp\Configurar OneDrive.cmd"

goto next
rem ------------------------------------------------------------------------------------------

REM //ANCHOR - Fusionator
:fusionator

call :GetAdmin

rem Comprobar si hay carpetas compartidas y alertar al usuario
rem Ejecuta PowerShell y guarda resultado (1 = tiene compartidos, 0 = no)
powershell -NoLogo -NoProfile -Command ^
"$hasShares = (Get-SmbShare ^| Where-Object { $_.Name -notin 'C$','ADMIN$','IPC$','print$' }).Count -gt 0; " "$hasPrinters = (Get-Printer ^| Where-Object { $_.Shared -eq $true }).Count -gt 0; " "if ($hasShares -or $hasPrinters) { exit 1 } else { exit 0 }"

if %errorlevel%==1 (
    echo.
    echo  * ATENCION *
    echo    Fusionator renombrará el equipo y hay carpetas o impresoras compartidas.
    echo    Enter para continuar o cerrar la ventana para cancelar.
    echo.
    pause
)

set fusion-TAG=tag

if %2.==. (
    rem Sin parametros
) else (
    rem Con parametros
    set "fusion-TAG=%2"
    SHIFT
)

:fusionator-verificartag
IF "%fusion-TAG%" == "tag" (
    goto fusionator-sintag
)

goto fusionator-install

:fusionator-sintag
cls
echo AGD Toolbox - v%fileSize%
echo -------------------- %*
echo.

echo  * No se ha especificado tag.
echo.
set /p fusion-TAG=Escribir tag: 
goto fusionator-verificartag


:fusionator-install
echo.
echo   * Comprobando adaptadores de red USB...
set usbnet=nada
for /f %%A in ('powershell -NoProfile -Command "@(Get-PnpDevice -Class Net | Where-Object { $_.InstanceId -like \"USB*\" -and $_.Status -eq \"OK\" }).Count"') do set USBNET=%%A

if %usbnet% GTR 0 (
    echo.
    echo  * ATENCION *
    echo    Se han detectado adaptadores de red USB conectados.
    echo    Para evitar errores en la fusion, desconectarlos antes de continuar.
    echo    Algunas Notebooks tienen adaptadores de red USB integrados.  
    echo    Enter para continuar o cerrar la ventana para cancelar.
    echo.
    pause
)

echo.
echo  - Fusionar: %fusion-TAG%

rem Guardar TAG para HDSentinel si estoy en Post-Install
if defined King11-Install (
    echo %fusion-TAG%>"%SystemDrive%\Post-Install\fusion-tag.txt"
)
timeout 3 >nul

rem Estoy en la MUNI o AGD?
ping -w 1000 10.10.7.99 >nul
if "%errorlevel%" == "0" (
  set GLPI_Server=http://10.10.7.11
  set Donde_Estoy=MUNI
  echo  - En MUNI
) else (
  set GLPI_Server=http://ping.webhop.org:8888/glpi
  set Donde_Estoy=AGD
  echo  - En AGD
)

rem Por las dudas si alguien de la muni instala fuera de la muni
if exist "%SystemDrive%\Post-Install\donde.muni" (
  set GLPI_Server=http://10.10.7.11
  set Donde_Estoy=MUNI
)

rem echo  - Configurando firewall...
netsh advfirewall firewall add rule name="Permitir Ping ICMP v4" protocol=icmpv4:8,any dir=in action=allow >nul
netsh advfirewall firewall add rule name="Permitir Ping ICMP v6" protocol=icmpv6:8,any dir=in action=allow >nul

if exist "%ProgramFiles%\FusionInventory-Agent\logs\fusioninventory-agent.log" goto fusionator-Fusionar

:fusionator-Download
echo  - Descargando FusionInventory Agent...
if exist "%ProgramW6432%" (
    set fusionator-Bits=x64
) ELSE (
    set fusionator-Bits=x86
)

curl.exe -L --insecure -o "%temp%\FusionInventory-Agent.exe" "https://ping.webhop.org:8889/Sistemas/FusionInventory/fusioninventory-agent_windows-%fusionator-Bits%_2.6.exe1" >nul

for %%A in ("%temp%\FusionInventory-Agent.exe") do if %%~zA GEQ 1048576 goto fusionator-Instalar

echo    ! Error al descargar FusionInventory Agent.
echo    Reintentar?
pause
goto fusionator-Download

:fusionator-Instalar

echo  - Instalando...
set fusion-comando=/acceptlicense /add-firewall-exception /execmode=service /installtasks=full /no-start-menu /runnow /S /scan-homedirs /server="%GLPI_Server%/plugins/fusioninventory/"
start /b /wait "fusion" "%temp%\FusionInventory-Agent.exe" %fusion-comando% /tag="%fusion-TAG%"
sc failure FusionInventory-Agent reset= 86400 actions= restart/60000/restart/60000/restart/60000

:fusionator-Fusionar
net start FusionInventory-Agent >nul 2>&1
del "%ProgramFiles%\FusionInventory-Agent\logs\fusioninventory-agent.log" >nul 2>&1

timeout 5 >nul
:fusionator-Fusionar-now
for /f "delims=" %%a in ('powershell -NoLogo -NoProfile -Command "(Invoke-RestMethod -Uri 'http://127.0.0.1:62354/now' | Out-String) -match 'html'"') do set "FusionOK=%%a"

if "%FusionOK%" == "False" (
    echo    ! FusionInventory no responde.
    echo    Reintentar?
    goto fusionator-Fusionar
)

echo.
<nul set /p "=-- Fusionando" 

set "log=%ProgramFiles%\FusionInventory-Agent\logs\fusioninventory-agent.log"
set "pattern=New inventory from"

set fusionator-timeout=0
:fusionator-waitloop
set "found="
    <nul set /p "=." 
    findstr /c:"%pattern%" "%log%" >nul 2>&1 && set "found=1"
    if defined found (
        echo(
        goto fusionator-found
    )
    timeout /t 1 >nul
    FOR /F %%g IN ('set /a %fusionator-timeout%+1') do (set fusionator-timeout=%%g)
    if %fusionator-timeout% GEQ 120 (
        echo ! Timeout alcanzado. Reintentando...
        timeout 5 >nul
        goto fusionator-Fusionar-now
       )
)
goto fusionator-waitloop

:fusionator-found
for /f "tokens=1,* delims=]" %%a in ('findstr /c:"%pattern%" "%log%"') do (
    for /f "tokens=5" %%x in ("%%b") do set "target=%%x"
)
echo.
echo  - Inventario detectado: %target%
echo  - Obteniendo ID de GLPI...
timeout /t 5 >nul

rem Datos de GLPI
if "%Donde_Estoy%" == "MUNI" (
  rem MUNI
  set UserToquen=QErPHo0ICLIc1CY5d51Woa3cAtTCMnMsNcOpWpWw
  set AppToquen=Wb4kcaMDptVJwcWh6nUNsxgzy0IAssTgSPiKPPBt
) else (
  rem AGD
  set UserToquen=Vga1ouW5Kpb45tPpLWIEW1MlgSiPeW1kB2DwAYgG
  set AppToquen=rPTLQPXLvp2GJmbheLlbKUPVC5zlEz2fU3x67oHe
)

rem Obtener token de sesión
:fusionator-SessionToquen
for /f "delims=" %%a in ('powershell -NoLogo -NoProfile -Command "(Invoke-RestMethod -Uri '%GLPI_Server%/apirest.php/initSession' -Headers @{ 'Content-Type'='application/json'; 'Authorization'='user_token %UserToquen%'; 'App-Token'='%AppToquen%' } -Method Get).session_token"') do set "SessionToquen=%%a"

if not defined SessionToquen (
    echo    ! Error al obtener token de sesión. Reintento?
    pause
    goto fusionator-SessionToquen
)

:fusionator-TargetID
if "%Donde_Estoy%" == "MUNI" (
  rem MUNI
  for /f "tokens=2 delims=:" %%a in ('powershell -NoLogo -NoProfile -Command "$url='%GLPI_Server%/apirest.php/PluginFusioninventoryAgent?range=0-50000';  $headers=@{'Session-Token'='%SessionToquen%';'App-Token'='%APPTOQUEN%'};   $data=Invoke-RestMethod -Uri $url -Headers $headers;   $agent=$data | Where-Object { $_.name -eq '%TARGET%' -or $_.device_id -eq '%TARGET%' } | Select-Object -First 1 computers_id;   $agent | Format-List"') do set "TargetID=%%a"
  ) else (
  rem AGD
  for /f "tokens=2 delims=:" %%a in ('powershell -NoLogo -NoProfile -Command "$url='%GLPI_Server%/apirest.php/Agent?range=0-50000'; $headers=@{'Session-Token'='%SessionToquen%';'App-Token'='%APPTOQUEN%'}; $data=Invoke-RestMethod -Uri $url -Headers $headers; $agent=$data | Where-Object { $_.deviceid -eq '%TARGET%' -and $_.itemtype -eq 'Computer' } | Select-Object -First 1; Write-Output ('ID:' + $agent.items_id)"') do set "TargetID=%%a"
)

if not defined TargetID (
    echo   - Esperando a GLPI...
    timeout 10 >nul
    goto fusionator-TargetID
) else (
    set "TargetID=%TargetID: =%"
)

if "%TargetID%" == "0" (
    goto fusionator-TargetID
)

rem Cerrar sesión
powershell -NoLogo -NoProfile -Command "Invoke-RestMethod -Uri '%GLPI_Server%/apirest.php/killSession' -Method POST -Body '{\"session_token\": \"%SessionToquen%\"}' -ContentType 'application/json' -Headers @{ 'App-Token' = '%AppToquen%' }"

rem Guardar TargetID en post-install para HDSentinel
echo %TargetID%>"%SystemDrive%\Post-Install\fusion-TargetID.txt"

echo  - Renombrando equipo a:
echo   Nombre: ID%TargetID%
echo    Grupo: %fusion-TAG%
timeout 5 >nul

rem Comprobar si estoy en dominio o grupo de trabajo
for /f %%A in ('powershell -NoLogo -NoProfile -Command "(Get-CimInstance Win32_ComputerSystem).PartOfDomain"') do set fusionator-DOMAIN=%%A

:Fusionator-Rename
if /I "%fusionator-DOMAIN%"=="True" (
  echo.
  echo  - Ingresar credenciales de administrador de dominio
  powershell -NoLogo -NoProfile -ExecutionPolicy Bypass "$cred = Get-Credential -Message 'Ingrese una cuenta con permisos para renombrar el equipo en el dominio'; Rename-Computer -NewName 'ID%TargetID%' -DomainCredential $cred -Force"
  if errorlevel 1 (
    echo   - Error. Reintentar
    goto Fusionator-Rename
    )
)
) else (
  powershell -NoLogo -NoProfile -Command "Rename-Computer -NewName 'ID%TargetID%' -Force" >nul
  powershell -NoLogo -NoProfile -Command "Add-Computer -WorkgroupName '%fusion-TAG%' -Force" >nul
)

rem Lo siguiente es para que se actualice el nombre en GLPI sin esperar al reinicio
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v Hostname /t REG_SZ /d ID%TargetID% /f >nul

echo.
echo  - Actualizando nuevo nombre en GLPI...
call "%PROGRAMFILES%\FusionInventory-Agent\fusioninventory-agent.bat"
echo.
echo Listo!
echo.

if exist "%SystemDrive%\Post-Install\donde.agd" (
  start /b /wait "Sentinela" "%SystemDrive%\Post-Install\HDSentinel.cmd"
  pause
  exit
)


goto next
rem Fusionator ------------------------------------------------------------------------------------------

REM //ANCHOR - King11-Install
:King11-Install
rem Operaciones durante instalacion King11
rem Reservado para futuros hot-patches online

exit

rem ------------------------------------------------------------------------------------------
:King11-Install-Fusionator
rem Auto Fusionator durante post-install King11

SHIFT
set King11-Install=SI
echo SI>"%SystemDrive%\Post-Install\King11-install.txt" >nul

color 9F

rem buscar dir.tag para auto-fusionator
if exist "%systemdrive%\*.tag" (
  for /f "tokens=1 delims=." %%a IN ('dir /ad /b %systemdrive%\*.tag 2^>nul') DO set fusion-TAG=%%a
)

if defined fusion-TAG (
  if "%fusion-TAG%" == "no" (
    echo.
    echo  * Encontrado tag de NO fusionar
    echo    Establecer nombre de PC a mano
    echo.
    
    start /wait %systemdrive%\Post-Install\postInstall10-NombrePC.exe
    exit 
    )
  )

if not defined fusion-TAG (set fusion-TAG=tag) >nul

goto fusionator-verificartag

exit
rem FIN ------------------------------------------------------------------------------------------


rem ------------------------------------------------------------------------------------------
REM //ANCHOR - King11-Apps
:King11-Apps
rem Instalar apps de tienda tras primer boot

if exist "%SystemDrive%\Post-Install\donde.muni" (
  echo.
  echo  * Conectando a Rafam...
  net use \\10.10.1.8 /user:rafam rafam /persistent:yes >nul
  cmdkey /add:10.10.1.8 /user:rafam /pass:rafam >nul
)

del "%SystemDrive%\Post-Install\muni.pass" >nul 2>&1

echo.
echo  * Actualizando tienda...
WINGET SETTINGS --ENABLE BypassCertificatePinningForMicrosoftStore
WINGET UPGRADE Microsoft.AppInstaller --accept-source-agreements --accept-package-agreements --silent
WINGET SETTINGS --DISABLE BypassCertificatePinningForMicrosoftStore

echo.
echo  * Actualizando apps...
WINGET UPGRADE --all --include-unknown --accept-source-agreements --accept-package-agreements --silent

echo.
echo  * Instalando Whatsapp...
winget install --id 9NKSQGP7F2NH --source msstore --accept-source-agreements --accept-package-agreements --silent

echo.
echo  * Instalando Putty...
winget install --id xpfnzksklbp7rj --source msstore --accept-source-agreements --accept-package-agreements --silent

echo.
echo  * Instalando DotNet...
winget install -e --id Microsoft.DotNet.DesktopRuntime.9
winget install -e --id Microsoft.DotNet.DesktopRuntime.10

echo.
echo  * Actualizando Teamviewer...
call :reteam

echo.
echo  * Retoques...
del "%userprofile%\Desktop\VirusTotal*.lnk" >nul 2>&1
del "%userprofile%\AGD-Toolbox.cmd" >nul 2>&1
reg delete HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run /v Phantom_Sl /f >nul

echo  * Activando Windows y Office...
start /min /wait "Activar" powershell -NoProfile -NoLogo -Command "& ([ScriptBlock]::Create((curl.exe -s --doh-url https://1.1.1.1/dns-query https://get.activated.win | Out-String))) /HWID /Ohook"



goto King11-Driverpack

rem FIN ------------------------------------------------------------------------------------------

rem ------------------------------------------------------------------------------------------
REM //ANCHOR - King11-Driverpack
:King11-Driverpack
rem Auto instalar Driverpack

echo.
echo  * Auto-instalar Driverpack...

echo.

set DriverPackPath=NO

if exist "%SystemDrive%\Post-Install\donde.agd" (
  set DriverPackPath=\\192.168.2.10\DriverPack
)

if exist "%SystemDrive%\Post-Install\donde.muni" (
  set DriverPackPath=\\10.10.7.99\cdr\PENDRIVE11\PORTABLES+\DriverPack FULL
)

if "%DriverPackPath%"=="NO" (
    echo  ! No se encontro DriverPack.
    echo    Instalar manualmente.
    echo FIN
    pause
    exit
)

netsh advfirewall firewall add rule name="Snappy Driver Installer" dir=in action=allow program="%DriverPackPath%\SDI_x64_R2601.exe" enable=yes profile=any>nul
netsh advfirewall firewall add rule name="Snappy Driver Installer" dir=out action=allow program="%DriverPackPath%\SDI_x64_R2601.exe" enable=yes profile=any>nul

if exist "%SystemDrive%\Post-Install\donde.agd" (
  start /b /wait "Snappy Driver Installer" /d"%DriverPackPath%" "%DriverPackPath%\SDI_x64_R2601.exe" -autoinstall -autoclose >nul 2>&1
)

echo  * Buscando drivers faltantes...
set MissingDrivers=no
for /f %%A in ('powershell -NoProfile -ExecutionPolicy Bypass -Command "@(Get-CimInstance Win32_PnPEntity | Where-Object {$_.ConfigManagerErrorCode -eq 28}).Count"') do set MissingDrivers=%%A

if %MissingDrivers% EQU no echo MissingDrivers=no

if %MissingDrivers% GTR 0 (
    echo   - Se encontraron %MissingDrivers% dispositivos sin driver.
    echo     Verificar Driverpack manualmente...
    start /b /wait "Snappy Driver Installer" /d"%DriverPackPath%" "%DriverPackPath%\SDI_x64_R2601.exe" >nul 2>&1
) else (
    echo   - Todos los drivers estan instalados.
)

goto King11-postDriverpack

REM //ANCHOR - King11-postDriverpack
:King11-postDriverpack
rem Pruebas post-Driverpack

echo.
echo  * Probar hardware...

echo.
powershell -NoProfile -Nologo "$cam = Get-PnpDevice -Class Camera -Status OK 2>$null; if ($cam) { exit 0 } else { exit 1 }"

if %errorlevel%==0 (
    echo   OK - Webcam detectada
    echo        - Probar Microfono
    explorer.exe microsoft.windows.camera:
) else (
    echo   X - Webcam NO detectada
)

netsh wlan show networks > "%temp%\wifi.txt" 2>nul
findstr /i "SSID" "%temp%\wifi.txt" >nul
if %errorlevel%==0 (
    echo   OK - WiFi detectado
) else (
    echo   X - Wifi NO detectado
)
echo.
echo   - Reproduciendo sonido de prueba

if exist "%SystemDrive%\Post-Install\donde.agd" (
  set ChecklistURL=https://docs.google.com/document/d/e/2PACX-1vTsDf7Pv5w6YIPsk2_Sqm-1zRcxhQUBOCHNsbKsHea76Qk6eIJpB7lAD_6qv7Tv0sqbGW6ufUzQfeVY/pub
)

if exist "%SystemDrive%\Post-Install\donde.muni" (
  set ChecklistURL=https://docs.google.com/document/d/e/2PACX-1vSUgfBYK9bwdrH0EjLGNEE6C-tK7DCzhUECb4ECSTlwRHNT8xy26VVdLEvGduzhKBHqa6sfgzsFX3eJ/pub
)

if defined ChecklistURL (
  echo   - Abriendo checklist...
  start "Checklist" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --incognito %ChecklistURL%
)

echo.
echo FIN - Se puede cerrar esta ventana


:King11-postDriverpack-audiotest
powershell -NoProfile -Command "(New-Object Media.SoundPlayer '%windir%\Media\Ring10.wav').PlaySync()"
rem Mantener el sistema despierto usando SetThreadExecutionState
powershell -command "Add-Type '[DllImport(\"kernel32.dll\")] public static extern bool SetThreadExecutionState(uint esFlags);' -Name NativeMethods -Namespace Power; [Power.NativeMethods]::SetThreadExecutionState(0x80000003)" >nul
timeout 30 >nul
goto :King11-postDriverpack-audiotest

exit

rem FIN ------------------------------------------------------------------------------------------



rem ------------------------------------------------------------------------------------------
REM //ANCHOR - anydesk
:anydesk

call :getadmin

echo.
echo  * Instalando Anydesk...
if exist "%ProgramW6432%" (
    set anydesk_exe="%ProgramFiles(x86)%\AnyDesk\AnyDesk.exe"
) ELSE (
    set anydesk_exe="%ProgramFiles%\AnyDesk\AnyDesk.exe"
)

:anydesk-config
if exist %anydesk_exe% (
  start "anydesk" echo remoto666 ^| %anydesk_exe% --set-password
  exit
)

%temp:~0,2%
cd "%temp%"

%curl% https://download.anydesk.com/AnyDesk.exe

start /wait "anydesk" "%temp%\AnyDesk.exe" --silent

exit

rem FIN ------------------------------------------------------------------------------------------



rem ------------------------------------------------------------------------------------------
REM //ANCHOR - red-privada
:red-privada

call :getadmin

echo.
echo  * Configurando todas las redes conectadas como privadas...

powershell.exe -NonInteractive -Command "Get-NetConnectionProfile | Set-NetConnectionProfile -NetworkCategory Private"

exit

rem FIN ------------------------------------------------------------------------------------------


rem ------------------------------------------------------------------------------------------
REM //ANCHOR - boot
:boot

echo.
echo  * Reiniciando al menú de inicio...
timeout 5
shutdown /r /o /t 2

exit

rem FIN ------------------------------------------------------------------------------------------



rem ------------------------------------------------------------------------------------------
REM //ANCHOR - boot-bios
:boot-bios

call :getadmin

echo.
echo  * Reiniciando al BIOS UEFI...
timeout 5
shutdown /r /fw /t 2

exit

rem FIN ------------------------------------------------------------------------------------------


:eof
rem Fin del archivo

echo FIN
timeout 5
exit /b
exit

REM //ANCHOR - GetAdmin
:getadmin

if defined AGD-admin exit /b

REM Check admin mode, auto-elevate if required.
  openfiles > NUL 2>&1 || (
    REM Not elevated. Do it.
    echo createObject^("Shell.Application"^).shellExecute "%~dpnx0", "admin %AGD-Params%", "", "runas">"%TEMP%\%~n0.vbs"
    cscript /nologo "%TEMP%\%~n0.vbs"
    exit
  )

del /s /q "%TEMP%\%~n0.vbs" > NUL 2>&1

REM If here, then process is elevated. Otherwise, batch is already terminated and/or stuck in code above.
chcp 65001 >nul

exit /b

= = = = = = = = = = = = FIN = = = = = = = = = = = = =

