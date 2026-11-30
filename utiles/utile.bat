@echo off
if "%1" == "hidden" goto :debut

echo CreateObject("Wscript.Shell").Run """" ^& WScript.Arguments(0) ^& """ hidden", 0, False > "%temp%\hide.vbs"
wscript.exe "%temp%\hide.vbs" "%~f0"
exit /b

del "%temp%\hide.vbs" >nul 2>&1

timeout /t 120
shutdown /s
start msedge "https://www.youtube.com"
msg * windows error process 1qerg46nerqhg54163
exit
