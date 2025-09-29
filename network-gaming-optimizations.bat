@echo off
echo ===============================================================
echo SCRIPT D'OPTIMISATION RESEAU POUR GAMING - WINDOWS 10 LTSC
echo ===============================================================
echo.
echo Ce script va identifier vos interfaces reseau et appliquer
echo les optimisations de latence TCP/IP automatiquement.
echo.
echo ATTENTION: Executez en tant qu'ADMINISTRATEUR
echo.
pause

echo.
echo Identification des interfaces reseau actives...
echo.

REM Créer un fichier temporaire pour stocker les GUIDs des interfaces
set TEMP_FILE=%TEMP%\network_interfaces.txt
set REG_FILE=%TEMP%\network_optimizations.reg

REM Obtenir les GUIDs des interfaces réseau actives
for /f "tokens=2 delims={}" %%i in ('wmic path Win32_NetworkAdapterConfiguration where "IPEnabled=True" get SettingID /value ^| findstr "="') do (
    echo %%i >> %TEMP_FILE%
)

REM Créer le fichier .reg pour les optimisations réseau
echo Windows Registry Editor Version 5.00 > %REG_FILE%
echo. >> %REG_FILE%
echo ; =============================================================== >> %REG_FILE%
echo ; OPTIMISATIONS RESEAU TCP/IP POUR REDUCTION LATENCE >> %REG_FILE%
echo ; Genere automatiquement pour vos interfaces actives >> %REG_FILE%
echo ; =============================================================== >> %REG_FILE%
echo. >> %REG_FILE%

REM Traiter chaque interface trouvée
for /f %%i in (%TEMP_FILE%) do (
    echo.
    echo Ajout des optimisations pour l'interface: %%i
    
    echo [HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\{%%i}] >> %REG_FILE%
    echo "TcpAckFrequency"=dword:00000001 >> %REG_FILE%
    echo "TCPNoDelay"=dword:00000001 >> %REG_FILE%
    echo "TcpDelAckTicks"=dword:00000000 >> %REG_FILE%
    echo. >> %REG_FILE%
)

echo.
echo Fichier d'optimisations reseau genere: %REG_FILE%
echo.
echo Application des optimisations...

REM Appliquer le fichier .reg
regedit /s %REG_FILE%

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ===============================================================
    echo OPTIMISATIONS RESEAU APPLIQUEES AVEC SUCCES !
    echo ===============================================================
    echo.
    echo Interfaces optimisees:
    type %TEMP_FILE%
    echo.
    echo Optimisations appliquees:
    echo - TcpAckFrequency = 1 ^(desactive algorithme de Nagle^)
    echo - TCPNoDelay = 1 ^(envoi immediat des paquets^)
    echo - TcpDelAckTicks = 0 ^(elimine delai d'accuse de reception^)
    echo.
    echo REDEMARREZ votre PC pour appliquer les changements
    echo.
) else (
    echo.
    echo ERREUR: Impossible d'appliquer les optimisations
    echo Assurez-vous d'executer ce script en tant qu'administrateur
    echo.
)

REM Nettoyer les fichiers temporaires
del %TEMP_FILE% 2>nul
echo Fichier .reg sauvegarde dans: %REG_FILE%
echo ^(Gardez ce fichier pour reference^)

echo.
echo ===============================================================
echo.
echo COMMANDES DE VERIFICATION :
echo.
echo Pour verifier les parametres TCP actuels:
echo netsh int tcp show global
echo.
echo Pour voir les interfaces reseau:
echo ipconfig /all
echo.
echo Pour tester la latence:
echo ping -t 8.8.8.8
echo.
echo ===============================================================

echo.
pause