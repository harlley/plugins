@echo off
rem Starts inboxia with the Windows binary for this machine. Mail data and settings live in
rem DATA_DIR, outside the package.
setlocal
set "arch=amd64"
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "arch=arm64"
if not defined DATA_DIR set "DATA_DIR=%APPDATA%\inboxia"
if not defined PORT set "PORT=4747"
if not defined APP_URL set "APP_URL=http://localhost:%PORT%"
"%~dp0inboxia-windows-%arch%.exe" %*
