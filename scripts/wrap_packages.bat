@echo off
setlocal EnableDelayedExpansion

REM ==========================================
REM Configuration
REM ==========================================

set MODULE=CUSTOMER_MANAGEMENT
set SOURCE_DIR=modules\%MODULE%
set RELEASE_DIR=release\%MODULE%

echo.
echo ==========================================
echo Oracle PL/SQL Package Wrapper
echo Module : %MODULE%
echo ==========================================
echo.

REM ==========================================
REM Verify wrap utility
REM ==========================================

where wrap >nul 2>&1

if errorlevel 1 (
    echo [ERROR] Oracle wrap utility not found.
    exit /b 1
)

REM ==========================================
REM Prepare release directory
REM ==========================================

if exist "%RELEASE_DIR%" rmdir /s /q "%RELEASE_DIR%"

mkdir "%RELEASE_DIR%"

set COUNT=0

REM ==========================================
REM Wrap package bodies
REM ==========================================

for %%f in ("%SOURCE_DIR%\*.pkb") do (

    echo Wrapping %%~nxf ...

    wrap ^
      iname=%%f ^
      oname=%RELEASE_DIR%\%%~nf_wrapped.plb

    if errorlevel 1 (
        echo.
        echo ERROR wrapping %%~nxf
        exit /b 1
    )

    copy "%SOURCE_DIR%\%%~nf.pks" "%RELEASE_DIR%" >nul

    set /a COUNT+=1
)

echo.
echo Wrapped !COUNT! package(s).

REM ==========================================
REM Generate install.sql
REM ==========================================

echo PROMPT Installing %MODULE% > "%RELEASE_DIR%\install.sql"
echo.>>"%RELEASE_DIR%\install.sql"

for %%f in ("%SOURCE_DIR%\*.pkb") do (

    echo @%%~nf.pks>>"%RELEASE_DIR%\install.sql"
    echo @%%~nf_wrapped.plb>>"%RELEASE_DIR%\install.sql"
    echo.>>"%RELEASE_DIR%\install.sql"

)

echo COMMIT;>>"%RELEASE_DIR%\install.sql"
echo EXIT;>>"%RELEASE_DIR%\install.sql"

echo.
echo install.sql generated.

echo.
echo Release created successfully.

exit /b 0
