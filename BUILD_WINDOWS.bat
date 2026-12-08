@echo off
cd /d "%~dp0"
where java >nul 2>nul || (echo Install JDK 25 first. & exit /b 1)
where gradle >nul 2>nul || (echo Install Gradle 9.8.2 first, or use GitHub Actions. & exit /b 1)
call gradle --no-daemon clean build
if errorlevel 1 exit /b 1
if not exist "build\libs\SmartMiningMacro-26.3-Fabric-0.2.0.jar" exit /b 1
if not exist dist mkdir dist
copy /Y "build\libs\SmartMiningMacro-26.3-Fabric-0.2.0.jar" "dist\SmartMiningMacro-26.3-Fabric.jar"
