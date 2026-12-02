@echo off
rem Run the duet-sql binary built for this Windows machine.
setlocal
set "arch=amd64"
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "arch=arm64"
if /i "%PROCESSOR_ARCHITEW6432%"=="ARM64" set "arch=arm64"
set "bin=%~dp0bin\duet-sql-windows-%arch%.exe"
if not exist "%bin%" (
  echo duet-sql has no build for windows/%arch% 1>&2
  exit /b 1
)
"%bin%" %*
exit /b %errorlevel%
