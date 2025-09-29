@echo off
echo ===============================================================
echo SCRIPT DE RESTAURATION - ANNULER LES OPTIMISATIONS BCDEDIT
echo ===============================================================
echo.
echo Ce script va restaurer les parametres BCDEdit par defaut
echo en cas de problemes de performance ou de stabilite.
echo.
echo ATTENTION: Executez en tant qu'ADMINISTRATEUR
echo.
pause

echo.
echo Restauration des parametres BCDEdit par defaut...
echo.

echo [1/6] Restauration Timer Platform Tick...
bcdedit /deletevalue useplatformtick

echo [2/6] Restauration TSC Sync Policy...
bcdedit /deletevalue tscsyncpolicy

echo [3/6] Restauration Dynamic Tick...
bcdedit /deletevalue disabledynamictick

echo [4/6] Restauration Boot Menu Timeout...
bcdedit /timeout 30

echo [5/6] Restauration Debug...
bcdedit /deletevalue debug

echo [6/6] Restauration HPET (valeur par defaut)...
bcdedit /deletevalue useplatformclock

echo.
echo ===============================================================
echo PARAMETRES BCDEDIT RESTAURES !
echo ===============================================================
echo.
echo Configuration BCDEdit actuelle:
echo.
bcdedit /enum {current}

echo.
echo REDEMARREZ votre PC pour appliquer les changements
echo.
echo ===============================================================

pause