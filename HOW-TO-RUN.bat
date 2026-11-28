@echo off
echo PRELIM ASP CLEARANCE - Run helper
echo.
echo STEP 1: Install VC runtime (fixes VWD setup download error)
echo   Double-click: D:\Installers\vcredist_2010_x86.exe
echo   OR run: D:\Installers\VCRuntime_x86\vc_runtime_x86.msi
echo.
echo STEP 2: Install Visual Web Developer from ISO (offline)
echo   Open: D:\Installers\en_visual_studio_2010_vwd_express_x86_dvd.iso
echo   Run setup.exe, install to D:\vwd10
echo.
echo STEP 3: Open website
echo   VWD Express - File - Open - Web Site - D:\PRELIM-ASP-CLEARANCE-SIR-NORMS
echo   Set Login.aspx as start page, press F5
echo.
echo Demo login: joshua / 1234
pause
