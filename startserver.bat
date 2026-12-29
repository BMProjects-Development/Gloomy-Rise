@ECHO OFF
SETLOCAL EnableDelayedExpansion
CD /D "%~dp0" >nul 2>&1

ECHO INFO: Searching for 64-bit Java 8...

SET "JAVA_EXEC="

FOR /D %%I IN (
    "C:\Program Files\Eclipse Adoptium\jdk-8*"
    "C:\Program Files\Eclipse Adoptium\jre-8*"
    "C:\Program Files\Java\jre1.8*"
    "C:\Program Files\Java\jdk1.8*"
    "C:\Program Files\Zulu\zulu-8*"
    "C:\Program Files\BellSoft\LibericaJDK-8*"
    "C:\Program Files\Amazon Corretto\jdk1.8*"
) DO (
    IF EXIST "%%I\bin\java.exe" (
        SET "JAVA_EXEC=%%I\bin\java.exe"
        GOTO :JAVAFOUND
    )
)

java -version 2>&1 | findstr /i "1.8" >nul 2>&1
IF %ERRORLEVEL% EQU 0 (
    SET "JAVA_EXEC=java"
    GOTO :JAVAFOUND
)

GOTO :JAVAERROR

:JAVAFOUND
ECHO INFO: Found Java 8 at "%JAVA_EXEC%"
IF NOT "%JAVA_EXEC%"=="java" (
    FOR %%A IN ("%JAVA_EXEC%") DO SET "PATH=%%~dpA;%PATH%"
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

"%JAVA_EXEC%" -jar "%~dp0serverstarter-2.4.1.jar"
PAUSE
EXIT /B %ERRORLEVEL%

:JAVAERROR
COLOR CF
ECHO ERROR: Could not find 64-bit Java 8 installed or in PATH.
ECHO Install Java 8 (for Minecraft 1.16.5 / Forge 36.2.34) and retry.
PAUSE
EXIT /B 1
