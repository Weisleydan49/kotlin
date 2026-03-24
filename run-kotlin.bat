@echo off
REM Kotlin Runner Script
REM Usage: run-kotlin.bat filename.kt

if "%1"=="" (
    echo Usage: run-kotlin.bat filename.kt
    echo.
    echo Available files:
    dir /b *.kt
    exit /b 1
)

set FILENAME=%1
set JARNAME=%FILENAME:~0,-3%.jar

echo Compiling %FILENAME%...
C:\Users\HomePC\Downloads\kotlinc\bin\kotlinc.bat "%FILENAME%" -include-runtime -d "%JARNAME%"

if errorlevel 1 (
    echo Compilation failed!
    exit /b 1
)

echo Running %JARNAME%...
java -jar "%JARNAME%"

echo.
echo Cleaning up...
del "%JARNAME%"
echo Done!
