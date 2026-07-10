@echo off
setlocal EnableDelayedExpansion

REM ==========================================================
REM Oracle PL/SQL Package Wrapper Utility
REM ==========================================================

if "%~1"=="" (
    echo.
    echo Usage:
    echo     wrap_packages.bat ^<MODULE_NAME^|ALL^>
    echo.
    exit /b 1
)

set ROOT=%~dp0..
set RELEASE_ROOT=%ROOT%\release
set MODULE=%~1

REM ==========================================================
REM Verify Oracle Wrap Utility
REM ==========================================================

where wrap >nul 2>&1

if errorlevel 1 (
    echo.
    echo [ERROR] Oracle wrap utility was not found.
    echo Ensure Oracle Client/Database is installed and wrap.exe is in PATH.
    exit /b 1
)

REM ==========================================================
REM Prepare Release Folder
REM ==========================================================

if not exist "%RELEASE_ROOT%" mkdir "%RELEASE_ROOT%"

REM ==========================================================
REM ALL MODULES
REM ==========================================================

if /I "%MODULE%"=="ALL" (

    call :WrapModule CUSTOMER_MANAGEMENT
    if errorlevel 1 exit /b 1

    call :WrapModule FINANCE
    if errorlevel 1 exit /b 1

    call :WrapModule HR
    if errorlevel 1 exit /b 1

    echo.
    echo ===========================================
    echo ALL MODULES WRAPPED SUCCESSFULLY
    echo ===========================================
    exit /b 0
)

call :WrapModule %MODULE%

exit /b %errorlevel%

REM ==========================================================
REM Wrap Module
REM ==========================================================

:WrapModule

set MODULE=%~1
set SOURCE_DIR=%ROOT%\modules\%MODULE%
set RELEASE_DIR=%RELEASE_ROOT%\%MODULE%
set LOG_FILE=%RELEASE_DIR%\wrap.log

echo.
echo ==========================================================
echo Wrapping Module : %MODULE%
echo ==========================================================

if not exist "%SOURCE_DIR%" (
    echo [ERROR] Module "%MODULE%" not found.
    exit /b 1
)

if exist "%RELEASE_DIR%" rmdir /s /q "%RELEASE_DIR%"

mkdir "%RELEASE_DIR%"

echo Build Started > "%LOG_FILE%"
echo Module : %MODULE% >> "%LOG_FILE%"
echo ======================================= >> "%LOG_FILE%"

set COUNT=0

for %%f in ("%SOURCE_DIR%\*.pkb") do (

    echo.
    echo Wrapping %%~nxf

    echo Wrapping %%~nxf>>"%LOG_FILE%"

    if not exist "%SOURCE_DIR%\%%~nf.pks" (

        echo Missing Specification : %%~nf.pks

        echo ERROR Missing %%~nf.pks>>"%LOG_FILE%"

        exit /b 1
    )

    wrap ^
        iname=%%f ^
        oname=%RELEASE_DIR%\%%~nf_wrapped.plb

    if errorlevel 1 (

        echo ERROR wrapping %%~nxf

        echo FAILED %%~nxf>>"%LOG_FILE%"

        exit /b 1
    )

    copy "%SOURCE_DIR%\%%~nf.pks" "%RELEASE_DIR%" >nul

    echo SUCCESS>>"%LOG_FILE%"

    set /a COUNT+=1
)

echo.
echo Wrapped !COUNT! package(s).

echo =======================================>>"%LOG_FILE%"
echo Packages Wrapped : !COUNT!>>"%LOG_FILE%"

REM ==========================================================
REM Generate install.sql
REM ==========================================================

echo PROMPT Installing %MODULE%>"%RELEASE_DIR%\install.sql"
echo.>>"%RELEASE_DIR%\install.sql"

for %%f in ("%SOURCE_DIR%\*.pkb") do (

    echo @%%~nf.pks>>"%RELEASE_DIR%\install.sql"
    echo @%%~nf_wrapped.plb>>"%RELEASE_DIR%\install.sql"
    echo.>>"%RELEASE_DIR%\install.sql"

)

echo COMMIT;>>"%RELEASE_DIR%\install.sql"
echo EXIT;>>"%RELEASE_DIR%\install.sql"

REM ==========================================================
REM Generate Manifest
REM ==========================================================

(
echo {
echo   "module":"%MODULE%",
echo   "packages":!COUNT!,
echo   "buildDate":"%DATE% %TIME%",
echo   "tool":"Oracle Wrap",
echo   "status":"SUCCESS"
echo }
)>"%RELEASE_DIR%\manifest.json"

echo.
echo install.sql generated.
echo manifest.json generated.
echo Release created successfully.

exit /b 0