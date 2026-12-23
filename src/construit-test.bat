@echo off
if not defined VCINSTALLDIR (echo Lance depuis une invite "x64 Native Tools" de Visual Studio & exit /b 1)
cd /d %~dp0
cl /nologo /std:c++20 /O2 /EHsc /MT /DNOMINMAX /I "%VISE_SDK%" /Fosortie\faux_jeu.obj /Fesortie\faux_jeu.exe faux_jeu.cpp d3d12.lib dxgi.lib dxguid.lib
