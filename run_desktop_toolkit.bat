@echo off
REM Start the portable or modular application using the current Python.
REM Add --simulation for training with the simulated desktop.
setlocal
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
    set "TOOLKIT_PYTHON=py -3"
) else (
    set "TOOLKIT_PYTHON=python"
)
if exist desktop_toolkit.py (
    %TOOLKIT_PYTHON% desktop_toolkit.py %*
) else (
    cd src
    %TOOLKIT_PYTHON% -m desktop_toolkit %*
)
exit /b %errorlevel%
