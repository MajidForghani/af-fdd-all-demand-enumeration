@echo off
setlocal
cd /d "%~dp0"
call conda activate af_fdd_final
if errorlevel 1 goto :error
python run_comprehensive.py --profile smoke --timeout 120 --memory-gib 12
if errorlevel 1 goto :error
echo.
echo Smoke test completed. Print the results.
pause
exit /b 0
:error
echo Smoke test failed. Stop.
pause
exit /b 1
