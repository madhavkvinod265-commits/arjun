REM filepath: c:\Users\Madhav\OneDrive\Desktop\arjun\InventoryManagement\build.bat
@echo off
cd /d "%~dp0"

echo === Java runtime info ===
java -version 2>&1
echo.
echo Checking for javac...
where javac >nul 2>&1
if errorlevel 1 (
  echo ERROR: javac not found. Install a JDK and add its \bin to PATH.
  echo See: https://adoptium.net/ or https://www.oracle.com/java/technologies/downloads/
  pause
  exit /b 1
)
echo javac version:
javac -version 2>&1
echo.
echo Compiling Java sources...
if not exist out mkdir out
javac -d out src\com\inventory\*.java
if errorlevel 1 (
  echo.
  echo Compilation failed. See messages above.
  pause
  exit /b 1
)
echo Compilation succeeded.
echo Running application...
java -cp out com.inventory.Main %*
echo Application exited.
pause