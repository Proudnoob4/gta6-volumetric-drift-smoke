@echo off
setlocal EnableDelayedExpansion
title Fumee de drift volumetrique - desinstallation
if not defined FUMEE_ESSAI tasklist | findstr /i "larp.exe larp-znver5.exe" >nul && (echo  Ferme le jeu d'abord. & goto fin)
set "L=%~1"
if not defined L for %%d in ("%~dp0.." "%~dp0..\.." "C:\LMB" "D:\LMB" "E:\LMB" "F:\LMB" "C:\Vodka" "D:\Vodka" "E:\Vodka" "F:\Vodka") do if not defined L (if exist "%%~d\bin\plugins\fumee_drift.asi" (set "L=%%~fd") else if exist "%%~d\plugins\fumee_drift.asi" set "L=%%~fd")
if not defined L (echo  Glisse ici le dossier du jeu puis appuie sur Entree : & set /p "L=> ")
set "L=!L:"=!"
set "P=!L!\bin\plugins"
if exist "!L!\vise_core.dll" set "P=!L!\plugins"
if exist "!L!\plugins\fumee_drift.asi" set "P=!L!\plugins"
for %%f in (fumee_drift.asi fumee_drift.ini fumee_drift.log fumee_drift.ancien.ini) do if exist "!P!\%%f" del "!P!\%%f"
if exist "!P!\fumee_drift.asi" (echo  ECHEC : fichier toujours present.) else (echo  Fumee de drift retiree. La fumee d'origine du jeu revient.)
:fin
echo.
if "%~2"=="" pause
