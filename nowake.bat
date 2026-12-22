@echo off
:: nowake.bat
:: nowake          - interactive window with timer
:: nowake -hide    - run in background (no window)
:: nowake -kill    - stop all background instances
:: nowake -?       - help
setlocal EnableExtensions

set "MARKER=nowake_keepawake_hidden"

if /i "%~1"==""       goto :NORMAL
if /i "%~1"=="-hide"  goto :HIDE
if /i "%~1"=="-kill"    goto :KILL
if /i "%~1"=="-status"  goto :STATUS
if /i "%~1"=="-?"       goto :HELP
if /i "%~1"=="/?"     goto :HELP
if /i "%~1"=="--help" goto :HELP
if /i "%~1"=="-h"     goto :HELP
echo [!] Unknown parameter: %~1
echo.
goto :HELP

:: ============================================================
:: Normal interactive mode
:: ============================================================
:NORMAL
powershell -ExecutionPolicy Bypass -EncodedCommand CgBBAGQAZAAtAFQAeQBwAGUAIAAtAE4AYQBtAGUAcwBwAGEAYwBlACAAVwBpAG4AQQBQAEkAIAAtAE4AYQBtAGUAIABQAG8AdwBlAHIAIAAtAE0AZQBtAGIAZQByAEQAZQBmAGkAbgBpAHQAaQBvAG4AIABAACIACgAgACAAIAAgAFsARABsAGwASQBtAHAAbwByAHQAKAAiAGsAZQByAG4AZQBsADMAMgAuAGQAbABsACIAKQBdAAoAIAAgACAAIABwAHUAYgBsAGkAYwAgAHMAdABhAHQAaQBjACAAZQB4AHQAZQByAG4AIAB1AGkAbgB0ACAAUwBlAHQAVABoAHIAZQBhAGQARQB4AGUAYwB1AHQAaQBvAG4AUwB0AGEAdABlACgAdQBpAG4AdAAgAGYAKQA7AAoAIgBAAAoACgAkAEUAUwBfAE8ATgAgACAAPQAgAFsAUwB5AHMAdABlAG0ALgBDAG8AbgB2AGUAcgB0AF0AOgA6AFQAbwBVAEkAbgB0ADMAMgAoACIAOAAwADAAMAAwADAAMAAzACIALAAgADEANgApAAoAJABFAFMAXwBPAEYARgAgAD0AIABbAFMAeQBzAHQAZQBtAC4AQwBvAG4AdgBlAHIAdABdADoAOgBUAG8AVQBJAG4AdAAzADIAKAAiADgAMAAwADAAMAAwADAAMAAiACwAIAAxADYAKQAKAAoAZgB1AG4AYwB0AGkAbwBuACAATwBuACAAIAB7ACAAWwBXAGkAbgBBAFAASQAuAFAAbwB3AGUAcgBdADoAOgBTAGUAdABUAGgAcgBlAGEAZABFAHgAZQBjAHUAdABpAG8AbgBTAHQAYQB0AGUAKAAkAEUAUwBfAE8ATgApACAAIAB8ACAATwB1AHQALQBOAHUAbABsACAAfQAKAGYAdQBuAGMAdABpAG8AbgAgAE8AZgBmACAAewAgAFsAVwBpAG4AQQBQAEkALgBQAG8AdwBlAHIAXQA6ADoAUwBlAHQAVABoAHIAZQBhAGQARQB4AGUAYwB1AHQAaQBvAG4AUwB0AGEAdABlACgAJABFAFMAXwBPAEYARgApACAAfAAgAE8AdQB0AC0ATgB1AGwAbAAgAH0ACgAKAE8AbgAKACQAcwB0AGEAcgB0ACAAPQAgAEcAZQB0AC0ARABhAHQAZQAKAEMAbABlAGEAcgAtAEgAbwBzAHQACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBUJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVXJSIAIAAtAEYAbwByAGUAZwByAG8AdQBuAGQAQwBvAGwAbwByACAARABhAHIAawBDAHkAYQBuAAoAVwByAGkAdABlAC0ASABvAHMAdAAgACIAUSUgACAAIABuAG8AdwBhAGsAZQAgACAAFCAgACAAMAQ6BEIEOAQyBD0EOAQ5BCAAQAQ1BDYEOAQ8BCAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAUSUiACAALQBGAG8AcgBlAGcAcgBvAHUAbgBkAEMAbwBsAG8AcgAgAEMAeQBhAG4ACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgBRJSAAIAAgACEEPgQ9BCAALwAgADcEMARBBEIEMAQyBDoEMAQgAC8AIAA8BD4EPQRWBEIEPgRABCAANwQwBDEEOwQ+BDoEPgQyBDAEPQQ+BCAAIAAgACAAIABRJSIAIAAtAEYAbwByAGUAZwByAG8AdQBuAGQAQwBvAGwAbwByACAAVwBoAGkAdABlAAoAVwByAGkAdABlAC0ASABvAHMAdAAgACIAUSUgACAAIAAXBEMEPwQ4BD0EOgQwBDoAIABDAHQAcgBsACsAQwAgADAEMQQ+BCAANwQwBDoEQAQ4BEIEOAQgADIEVgQ6BD0EPgQgACAAIAAgACAAIAAgACAAUSUiACAALQBGAG8AcgBlAGcAcgBvAHUAbgBkAEMAbwBsAG8AcgAgAEQAYQByAGsARwByAGEAeQAKAFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiAFolUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJVAlUCVQJV0lIgAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABEAGEAcgBrAEMAeQBhAG4ACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgAiAAoAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIAAgABoEPgQ8BD8EIAAgACAAIAAgADoAIAAiACAALQBOAG8ATgBlAHcAbABpAG4AZQAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABEAGEAcgBrAEcAcgBhAHkACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAJABlAG4AdgA6AEMATwBNAFAAVQBUAEUAUgBOAEEATQBFACAALQBGAG8AcgBlAGcAcgBvAHUAbgBkAEMAbwBsAG8AcgAgAFcAaABpAHQAZQAKAFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAiACAAIAAXBDAEPwRDBEkENQQ9BD4EIAA6ACAAIgAgAC0ATgBvAE4AZQB3AGwAaQBuAGUAIAAtAEYAbwByAGUAZwByAG8AdQBuAGQAQwBvAGwAbwByACAARABhAHIAawBHAHIAYQB5AAoAVwByAGkAdABlAC0ASABvAHMAdAAgACgAJABzAHQAYQByAHQALgBUAG8AUwB0AHIAaQBuAGcAKAAiAEgASAA6AG0AbQA6AHMAcwAgACAAZABkAC4ATQBNAC4AeQB5AHkAeQAiACkAKQAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABXAGgAaQB0AGUACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgAiAAoAJAB0AGkAYwBrACAAPQAgADAACgB0AHIAeQAgAHsACgAgACAAIAAgAHcAaABpAGwAZQAgACgAJAB0AHIAdQBlACkAIAB7AAoAIAAgACAAIAAgACAAIAAgACQAZQAgAD0AIAAoAEcAZQB0AC0ARABhAHQAZQApACAALQAgACQAcwB0AGEAcgB0AAoAIAAgACAAIAAgACAAIAAgACQAdAAgAD0AIAAiACAAIAAQBDoEQgQ4BDIEPQQ+BCAAIAA6ACAAIAB7ADAAOgBEADIAfQA6AHsAMQA6AEQAMgB9ADoAewAyADoARAAyAH0AIAAgACAAIgAgAC0AZgAgAFsAaQBuAHQAXQAkAGUALgBUAG8AdABhAGwASABvAHUAcgBzACwAIAAkAGUALgBNAGkAbgB1AHQAZQBzACwAIAAkAGUALgBTAGUAYwBvAG4AZABzAAoAIAAgACAAIAAgACAAIAAgAFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAoACIAYAByACIAIAArACAAJAB0ACkAIAAtAE4AbwBOAGUAdwBsAGkAbgBlACAALQBGAG8AcgBlAGcAcgBvAHUAbgBkAEMAbwBsAG8AcgAgAEQAYQByAGsARwByAGEAeQAKACAAIAAgACAAIAAgACAAIABTAHQAYQByAHQALQBTAGwAZQBlAHAAIAAtAFMAZQBjAG8AbgBkAHMAIAAxAAoAIAAgACAAIAAgACAAIAAgACQAdABpAGMAawArACsACgAgACAAIAAgACAAIAAgACAAaQBmACAAKAAkAHQAaQBjAGsAIAAtAGcAZQAgADMAMAApACAAewAgAE8AbgA7ACAAJAB0AGkAYwBrACAAPQAgADAAIAB9AAoAIAAgACAAIAB9AAoAfQAgAGYAaQBuAGEAbABsAHkAIAB7AAoAIAAgACAAIABPAGYAZgAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIgAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIgAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIAAgACAENQQ2BDgEPAQgAEEEPQRDBCAAMgRWBDQEPQQ+BDIEOwQ1BD0EPgQuACAAFAQ+BCAAPwQ+BDEEMARHBDUEPQQ9BE8EIQAiACAALQBGAG8AcgBlAGcAcgBvAHUAbgBkAEMAbwBsAG8AcgAgAEcAcgBlAGUAbgAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIgAKACAAIAAgACAAUwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBTAGUAYwBvAG4AZABzACAAMgAKAH0ACgA=
exit /b

:: ============================================================
:: Hidden background mode
:: PS script is written line-by-line via echo - no long vars.
:: ============================================================
:HIDE
set "PS_TMP=%TEMP%\nowake_keepawake_hidden.ps1"
set "VBS_TMP=%TEMP%\nowake_launcher.vbs"

(
echo Add-Type -Namespace WinAPI -Name Power -MemberDefinition @"
echo     [DllImport("kernel32.dll"^)]
echo     public static extern uint SetThreadExecutionState(uint f^);
echo "@
echo $ES_ON  = [System.Convert]::ToUInt32("80000003", 16^)
echo $ES_OFF = [System.Convert]::ToUInt32("80000000", 16^)
echo try {
echo     while ($true^) {
echo         # nowake_keepawake_hidden
echo         [WinAPI.Power]::SetThreadExecutionState($ES_ON^) ^| Out-Null
echo         Start-Sleep -Seconds 30
echo     }
echo } finally {
echo     [WinAPI.Power]::SetThreadExecutionState($ES_OFF^) ^| Out-Null
echo }
) > "%PS_TMP%"

(
echo CreateObject("WScript.Shell"^).Run "powershell -NoProfile -ExecutionPolicy Bypass -File ""%PS_TMP%""", 0, False
) > "%VBS_TMP%"

wscript.exe "%VBS_TMP%"
echo [v] nowake started in background.
echo     Stop: nowake -kill   or Task Manager (powershell.exe)
exit /b

:: ============================================================
:: -status: show uptime of background instance
:: ============================================================
:STATUS
powershell -NoProfile -Command "$p = Get-CimInstance Win32_Process -Filter 'Name=''powershell.exe''' | Where-Object { $_.CommandLine -like '*%MARKER%*' -and $_.ProcessId -ne $PID } | Select-Object -First 1; if ($p) { $up = (Get-Date) - $p.CreationDate; Write-Host ('[v] nowake is running  |  uptime: ' + ('{0:D2}:{1:D2}:{2:D2}' -f [int]$up.TotalHours, $up.Minutes, $up.Seconds)) } else { Write-Host '[i] nowake is not running in background.' }; Write-Host ''; Write-Host 'Window closes in 5 seconds...'; Start-Sleep -Seconds 5"
exit /b

:: ============================================================
:: -kill: stop all background instances
:: ============================================================
:KILL
powershell -NoProfile -Command "$f = Get-CimInstance Win32_Process -Filter 'Name=''powershell.exe''' | Where-Object { $_.CommandLine -like '*%MARKER%*' -and $_.ProcessId -ne $PID }; if ($f) { @($f) | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }; Write-Host ('[v] Stopped processes: ' + @($f).Count) } else { Write-Host '[i] No active background instances found.' }"
exit /b

:: ============================================================
:: Help
:: ============================================================
:HELP
echo.
echo nowake - blocks sleep, screensaver and monitor shutoff
echo.
echo Usage:
echo   nowake          - interactive window with timer
echo   nowake -hide    - run in background (no window)
echo   nowake -status  - show uptime of background instance
echo   nowake -kill    - stop all background instances
echo   nowake -?       - this help
echo.
echo To stop background mode:
echo   1) nowake -kill
echo   2) Task Manager ^> Details ^> find powershell.exe
echo.
exit /b
