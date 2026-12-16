@echo off

cargo build --release --locked
if errorlevel 1 exit /b %errorlevel%

cargo test --release --locked
if errorlevel 1 exit /b %errorlevel%

if not exist dist mkdir dist
if errorlevel 1 exit /b %errorlevel%

copy /y target\release\hello.exe dist\hello.exe
if errorlevel 1 exit /b %errorlevel%
