@echo off
if not defined VCINSTALLDIR (echo Lance depuis une invite "x64 Native Tools" de Visual Studio & exit /b 1)
cd /d %~dp0
if not defined VISE_SDK (echo Definis VISE_SDK = dossier include du SDK VISE & exit /b 1)
set INC=/I "%VISE_SDK%"
if not exist sortie\mh mkdir sortie\mh
cl /nologo /c /O2 /MT /Fosortie\mh\ minhook\src\buffer.c minhook\src\hook.c minhook\src\trampoline.c minhook\src\hde\hde64.c || exit /b 1
cl /nologo /std:c++20 /O2 /EHa /MT /LD /DNOMINMAX /DWIN32_LEAN_AND_MEAN %INC% /Fosortie\module.obj /Fesortie\fumee_drift.asi module.cpp sortie\mh\*.obj dxguid.lib user32.lib || exit /b 1
cl /nologo /std:c++20 /O2 /EHa /MT /LD /DNOMINMAX /DWIN32_LEAN_AND_MEAN /DFUMEE_ATTENTE=2 %INC% /Fosortie\module2.obj /Fesortie\fumee_drift_detour.asi module.cpp sortie\mh\*.obj dxguid.lib user32.lib || exit /b 1
cl /nologo /O2 /MT /LD /Fosortie\faux_ngx.obj /Fesortie\_nvngx.dll faux_ngx.cpp || exit /b 1
cl /nologo /std:c++20 /O2 /EHsc /MT /DNOMINMAX %INC% /Fosortie\faux_jeu.obj /Fesortie\faux_jeu.exe faux_jeu.cpp d3d12.lib dxgi.lib dxguid.lib || exit /b 1
