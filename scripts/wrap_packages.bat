@echo off

set MODULE=CUSTOMER_MANAGEMENT

if not exist release mkdir release

if not exist release\%MODULE% mkdir release\%MODULE%

echo ==================================
echo Wrapping packages...
echo ==================================

for %%f in (modules\%MODULE%\*.pkb) do (

    echo Wrapping %%~nxf

    wrap ^
      iname=%%f ^
      oname=release\%MODULE%\%%~nf_wrapped.plb
)

copy modules\%MODULE%\*.pks release\%MODULE%\

echo Done.