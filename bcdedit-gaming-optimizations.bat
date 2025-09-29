@echo off
echo ===============================================================
echo SCRIPT D'OPTIMISATION BCDEDIT POUR GAMING - WINDOWS 10 LTSC
echo ===============================================================
echo.
echo ATTENTION: Ce script doit etre execute en tant qu'ADMINISTRATEUR
echo.
pause

echo.
echo Application des optimisations BCDEdit...
echo.

REM Optimisations Timer
echo [1/6] Configuration Timer Platform Tick...
bcdedit /set useplatformtick yes

echo [2/6] Configuration TSC Sync Policy...
bcdedit /set tscsyncpolicy Enhanced

echo [3/6] Desactivation Dynamic Tick...
bcdedit /set disabledynamictick yes

echo [4/6] Optimisation Boot Menu Timeout...
bcdedit /timeout 3

echo [5/6] Configuration Debug...
bcdedit /set debug off

echo [6/6] Test HPET - Desactivation (recommande pour la plupart des systemes)...
bcdedit /deletevalue useplatformclock

echo.
echo ===============================================================
echo OPTIMISATIONS APPLIQUEES AVEC SUCCES !
echo ===============================================================
echo.
echo IMPORTANT: 
echo - REDEMARREZ votre PC pour appliquer les changements
echo - Si vous rencontrez des problemes, executez: restore_bcdedit.bat
echo - Testez les performances avec LatencyMon et vos jeux
echo.
echo Si HPET desactive cause des problemes, executez cette commande:
echo bcdedit /set useplatformclock true
echo.
echo ===============================================================

REM Affichage de la configuration actuelle
echo Configuration BCDEdit actuelle:
echo.
bcdedit /enum {current}

echo.
echo Script termine. Appuyez sur une touche pour fermer...
pause >nul