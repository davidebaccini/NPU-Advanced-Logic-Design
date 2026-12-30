@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "REPO_ROOT=%%~fI"

set "SETTINGS_BAT=C:\AMDDesignTools\2025.2\Vitis\settings64.bat"
set "ARM_GCC=C:\AMDDesignTools\2025.2\Vitis\gnu\aarch32\nt\gcc-arm-none-eabi\bin\arm-none-eabi-gcc.exe"
set "ZYNQ_EMU_DIR=C:\AMDDesignTools\2025.2\Vitis\data\emulation\platforms\zynq\sw\a9_linux\qemu"

if not exist "%SETTINGS_BAT%" (
    echo [ERROR] Vitis settings script not found: "%SETTINGS_BAT%"
    exit /b 1
)

call "%SETTINGS_BAT%"

set "MISSING_PREREQ=0"
if not exist "%ARM_GCC%" (
    echo [ERROR] Missing ARM bare-metal compiler: "%ARM_GCC%"
    set "MISSING_PREREQ=1"
)
if not exist "%ZYNQ_EMU_DIR%" (
    echo [ERROR] Missing Vitis Zynq platform files: "%ZYNQ_EMU_DIR%"
    set "MISSING_PREREQ=1"
)

if "%MISSING_PREREQ%"=="1" (
    echo.
    echo This installation currently only has Vivado / Vitis for HLS.
    echo Open "Add Design Tools or Devices 2025.2" from the Windows Start Menu
    echo and install "Vitis" ^(Embedded Development^) to enable Cortex-A9 ELF builds.
    exit /b 1
)

echo [INFO] Building Vitis dual-core platform and applications...
call vitis -s "%SCRIPT_DIR%build_vitis_workspace.py"
if errorlevel 1 (
    echo [ERROR] Vitis workspace build failed.
    exit /b 1
)

echo.
echo [INFO] Build completed. Generated ELF files:
if exist "%REPO_ROOT%\npu_cpu0\build\*.elf" (
    for %%F in ("%REPO_ROOT%\npu_cpu0\build\*.elf") do echo   CPU0: %%~fF
) else (
    echo   CPU0: ^(not found in %REPO_ROOT%\npu_cpu0\build^)
)
if exist "%REPO_ROOT%\npu_cpu1\build\*.elf" (
    for %%F in ("%REPO_ROOT%\npu_cpu1\build\*.elf") do echo   CPU1: %%~fF
) else (
    echo   CPU1: ^(not found in %REPO_ROOT%\npu_cpu1\build^)
)

exit /b 0
