@echo off
setlocal EnableDelayedExpansion
title Fumee de drift volumetrique 2.3 - installation
cd /d "%~dp0"
echo.
echo  Fumee de drift volumetrique 2.3 pour GTA VI (LMB)
echo  -------------------------------------------------
if not defined FUMEE_ESSAI tasklist | findstr /i "larp.exe larp-znver5.exe" >nul && (echo  Ferme le jeu d'abord. & goto fin)
set "L=%~1"
if not defined L for %%d in ("%~dp0.." "%~dp0..\.." "C:\LMB" "D:\LMB" "E:\LMB" "F:\LMB" "C:\Vodka" "D:\Vodka" "E:\Vodka" "F:\Vodka") do if not defined L (if exist "%%~d\bin\vise_core.dll" (set "L=%%~fd") else if exist "%%~d\vise_core.dll" set "L=%%~fd")
if not defined L (
 echo  Dossier LMB non trouve automatiquement.
 echo  Glisse ici le dossier du jeu ^(LMB, Vodka...^) puis appuie sur Entree :
 set /p "L=> "
)
set "L=!L:"=!"
set "B=!L!\bin"
if exist "!L!\vise_core.dll" set "B=!L!"
if not exist "!B!\vise_core.dll" (echo. & echo  ERREUR : VISE est introuvable dans "!B!". & echo  Il faut LMB ou Vodka 0.8.1 ou plus recent avec VISE installe ^(vise_core.dll^). & goto fin)
if not exist "!B!\plugins" mkdir "!B!\plugins"
copy /y "fichiers\fumee_drift.asi" "!B!\plugins\" >nul || (echo  ERREUR de copie. & goto fin)
if exist "!B!\plugins\fumee_drift.ini" (
 findstr /b "Carrosserie" "!B!\plugins\fumee_drift.ini" >nul && (echo  Tes reglages actuels sont gardes.) || (move /y "!B!\plugins\fumee_drift.ini" "!B!\plugins\fumee_drift.ancien.ini" >nul & copy /y "fichiers\fumee_drift.ini" "!B!\plugins\" >nul & echo  Anciens reglages mis de cote : fumee_drift.ancien.ini)
) else copy /y "fichiers\fumee_drift.ini" "!B!\plugins\" >nul
if exist "!B!\scripts\fumee_drift.luau" del "!B!\scripts\fumee_drift.luau"
fc /b "fichiers\fumee_drift.asi" "!B!\plugins\fumee_drift.asi" >nul || (echo  ERREUR : la copie ne correspond pas. & goto fin)
echo.
echo  Installe dans "!B!\plugins".
echo  Dans le jeu : DLSS + Ray Reconstruction actives. Reglages : fumee_drift.ini
:fin
echo.
if "%~2"=="" pause
