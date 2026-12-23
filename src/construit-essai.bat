@echo off
if not defined VCINSTALLDIR (echo Lance depuis une invite "x64 Native Tools" de Visual Studio & exit /b 1)
cd /d %~dp0
cl /nologo /std:c++20 /O2 /EHsc /MD /DNOMINMAX /Fosortie\essai.obj /Fesortie\essai.exe essai.cpp d3d12.lib dxgi.lib dxguid.lib
