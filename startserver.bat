@ECHO OFF
SETLOCAL
CD /D "%~dp0" >nul 2>&1

ECHO INFO: Checking Java installation...
java -version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 GOTO JAVAERROR

java -version 2>&1 | findstr /i "64-Bit" >nul 2>&1
IF %ERRORLEVEL% EQU 0 (
    ECHO INFO: Found 64-bit Java
) ELSE (
    ECHO WARN: Could not confirm 64-bit Java, continuing anyway...
)

IF NOT EXIST "%~dp0serverstarter-2.4.1.jar" (
    ECHO INFO: Downloading serverstarter-2.4.1.jar...
    curl.exe -fSL "https://github.com/TeamAOF/ServerStarter/releases/download/v2.4.1/serverstarter-2.4.1.jar" -o "%~dp0serverstarter-2.4.1.jar"
    IF %ERRORLEVEL% NEQ 0 (
        ECHO WARN: curl failed, trying bitsadmin...
        %SYSTEMROOT%\SYSTEM32\bitsadmin.exe /rawreturn /nowrap /transfer starter /dynamic /download /priority foreground "https://github.com/TeamAOF/ServerStarter/releases/download/v2.4.1/serverstarter-2.4.1.jar" "%~dp0serverstarter-2.4.1.jar"
    )
)

IF NOT EXIST "%~dp0serverstarter-2.4.1.jar" (
    ECHO ERROR: Failed to download serverstarter-2.4.1.jar
    PAUSE
    EXIT /B 1
)

java -jar "%~dp0serverstarter-2.4.1.jar"
PAUSE
EXIT /B %ERRORLEVEL%

:JAVAERROR
COLOR CF
ECHO ERROR: Could not find Java installed or in PATH.
ECHO Install 64-bit Java 8 (for Minecraft 1.16.5 / Forge 36.2.34) and retry.
PAUSE
EXIT /B 1