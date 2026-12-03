@echo off
setlocal
set "JDK=C:\Program Files\Java\jdk-21.0.12\bin"
if not exist "build\classes" mkdir "build\classes"
if exist "build\sources.txt" del "build\sources.txt"
for /r "src" %%f in (*.java) do echo %%f>>"build\sources.txt"
"%JDK%\javac.exe" -encoding UTF-8 -d "build\classes" @"build\sources.txt"
if errorlevel 1 (
    echo.
    echo Build GAGAL
    exit /b 1
)
echo Build OK - kelas tersimpan di build\classes
endlocal
