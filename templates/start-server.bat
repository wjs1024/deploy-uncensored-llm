@echo off
chcp 65001 >nul
title LLM Server (remote devices via Tailscale)
rem === Fill these in during deployment ===
set "CUDA_DLL_DIR=D:\AI\cuda\<path-to-dll-folder>"
set "ENGINE_DIR=D:\AI\<engine-folder>"
set "MODEL=D:\AI\models\<model-file>"
set "KEYFILE=D:\AI\api_key.txt"
set "TS_IP=<tailscale-100.x.x.x>"
set "TS_NAME=<tailscale-machine-name>"
rem =======================================
set "PATH=%CUDA_DLL_DIR%;%ENGINE_DIR%\.venv\Scripts;%PATH%"
cd /d "%ENGINE_DIR%"

rem Basalt example. NEVER use --host 0.0.0.0 without an API key.
bin\basalt.exe serve "%MODEL%" --kv int8 --max-context <N> --vram-reserve-mib <N> --vision dynamic --stall-seconds 180 --host 0.0.0.0 --api-key-file "%KEYFILE%" --allowed-host %TS_IP% --allowed-host %TS_NAME%

rem llama.cpp example:
rem set /p APIKEY=<"%KEYFILE%"
rem llama-server.exe -m "%MODEL%" -c <N> -ngl 99 --n-cpu-moe <N> -fa on -ctk q8_0 -ctv q8_0 --jinja --host 0.0.0.0 --port 8080 --api-key %APIKEY%

echo.
echo The model server has stopped. Remote devices can no longer connect.
pause
