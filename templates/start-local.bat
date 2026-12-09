@echo off
chcp 65001 >nul
title Local LLM (this PC only)
rem === Fill these in during deployment ===
rem CUDA_DLL_DIR: folder(s) holding cudart/cublas DLLs (leave empty if the engine bundles them)
set "CUDA_DLL_DIR=D:\AI\cuda\<path-to-dll-folder>"
set "ENGINE_DIR=D:\AI\<engine-folder>"
set "MODEL=D:\AI\models\<model-file>"
rem =======================================
set "PATH=%CUDA_DLL_DIR%;%ENGINE_DIR%\.venv\Scripts;%PATH%"
cd /d "%ENGINE_DIR%"

rem Basalt example (replace with the final tuned flags from step 05):
bin\basalt.exe serve "%MODEL%" --kv int8 --max-context <N> --vram-reserve-mib <N> --vision dynamic --stall-seconds 180 --open

rem llama.cpp example:
rem llama-server.exe -m "%MODEL%" -c <N> -ngl 99 --n-cpu-moe <N> -fa on -ctk q8_0 -ctv q8_0 --jinja --port 8080
rem (llama.cpp has no --open; add: start "" http://127.0.0.1:8080  before the server line)

echo.
echo The model server has stopped. If this was unexpected, read the messages above.
pause
