@echo off
echo ========================================
echo    LARAVEL PROJECT RESET SCRIPT
echo ========================================
echo.

echo [1/15] Clearing application cache...
php artisan cache:clear

echo [2/15] Clearing configuration cache...
php artisan config:clear

echo [3/15] Clearing route cache...
php artisan route:clear

echo [4/15] Clearing view cache...
php artisan view:clear

echo [5/15] Clearing compiled services...
php artisan clear-compiled

echo [6/15] Optimizing autoloader...
composer dump-autoload

echo [7/15] Clearing bootstrap cache...
php artisan optimize:clear

echo [8/15] Recreating configuration cache...
php artisan config:cache

echo [9/15] Recreating route cache...
php artisan route:cache

echo [10/15] Recreating view cache...
php artisan view:cache

echo [11/15] Optimizing application...
php artisan optimize

echo [12/15] Clearing session files...
del /q storage\framework\sessions\* 2>nul

echo [13/15] Clearing log files...
del /q storage\logs\*.log 2>nul

echo [14/15] Clearing temporary files...
del /q storage\framework\cache\* 2>nul
del /q storage\framework\views\* 2>nul

echo [15/15] Setting proper permissions...
icacls storage /grant Everyone:F /T 2>nul
icacls bootstrap\cache /grant Everyone:F /T 2>nul

echo.
echo ========================================
echo    PROJECT RESET COMPLETED!
echo ========================================
echo.
echo Your Laravel project has been reset to a fresh state.
echo All caches have been cleared and recreated.
echo.
pause




