@echo off
cd /d "%~dp0"
call :make "Hunza" "hunza.jpeg" "hunza valley.jpeg" "6.jpeg" "hero.jpg"
call :make "SkarduLake" "skardu.jpeg" "sakardu.jpeg" "5.jpeg"
call :make "SwatValley" "swat.jpeg" "swat valley.jpeg" "3.jpeg"
call :make "Badshahi Mosque" "lahore.jpeg"
call :make "LahoreFort" "lahore fort.jpeg" "4.jpeg"
call :make "MohenjoDaro" "mohejo-daro.jpeg" "2.jpeg"
call :make "Ziarat Residency" "ziarat.jpeg" "1.jpeg"
call :make "FairyMeadows" "banner.jpg"
call :make "chapli kabab" "chapli-kabab.jpeg"
call :make "MultanPottery" "pottery.jpeg"
call :make "Qawali" "qawwali.jpeg"
call :make "ShandurPolo" "shandur.jpeg"
call :make "ajrak" "ajrak.jpeg"
call :make "Basant" "basant.jpeg"
call :make "Biryani" "biryani.jpeg"
call :make "Eid" "eid.jpeg"
call :make "Sajji" "sajji.jpeg"
echo Done.
pause
exit /b

:make
for %%f in ("%~1.*") do (
  set "src=%%f"
  goto copyall
)
echo NOT FOUND: %~1
exit /b
:copyall
shift
if "%~1"=="" exit /b
copy /y "%src%" "%~1" >nul 2>&1
goto copyall