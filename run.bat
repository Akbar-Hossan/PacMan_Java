@echo off
:: Navigate to the directory where this script is located
cd /d "%~dp0"

:: 1. Clean up old class files in the root if they exist
if exist *.class del *.class

:: 2. Compile all source code inside 'src/pacman' into the 'bin' directory
echo Compiling PacMan...
javac -d bin src/pacman/*.java

:: 3. Check if compilation was successful, then run the game
if %errorlevel% equ 0 (
    echo Launching game...
    java -cp bin pacman.App
) else (
    echo.
    echo [ERROR] Compilation failed! Check your Java code for errors.
    pause
)