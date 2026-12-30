@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "SETTINGS_BAT=C:\AMDDesignTools\2025.2\Vitis\settings64.bat"

if not exist "%SETTINGS_BAT%" (
    echo [ERROR] Vitis settings script not found: "%SETTINGS_BAT%"
    exit /b 1
)

call "%SETTINGS_BAT%"

where xsdb >nul 2>&1
if errorlevel 1 (
    echo [ERROR] "xsdb" was not found on PATH.
    echo Open "Add Design Tools or Devices 2025.2" from the Windows Start Menu
    echo and install "Vitis" ^(Embedded Development^) to enable XSDB JTAG launch.
    exit /b 1
)

echo [INFO] Launching 8-neuron dual-core NPU on ZedBoard via XSDB...
call xsdb "%SCRIPT_DIR%run_zedboard.tcl"
if errorlevel 1 (
    echo [ERROR] ZedBoard XSDB launch failed.
    exit /b 1
)

exit /b 0
