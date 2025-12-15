@echo off
echo ========================================
echo Installing Required Packages
echo ========================================
echo.
echo This will install all packages needed for:
echo - Breast Tumor.ipynb (Jupyter Notebook)
echo - app.py (Flask API Server)
echo.
pause

echo.
echo Installing packages...
python -m pip install -r requirements.txt

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Installation completed successfully!
    echo ========================================
    echo.
    echo You can now run:
    echo   - python app.py (to start the Flask server)
    echo   - jupyter notebook (to open Jupyter Notebook)
) else (
    echo.
    echo ========================================
    echo Installation failed!
    echo ========================================
    echo Please check the error messages above.
)

echo.
pause

