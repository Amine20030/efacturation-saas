#!/bin/bash

echo "========================================"
echo "    LARAVEL PROJECT RESET SCRIPT"
echo "========================================"
echo

echo "[1/15] Clearing application cache..."
php artisan cache:clear

echo "[2/15] Clearing configuration cache..."
php artisan config:clear

echo "[3/15] Clearing route cache..."
php artisan route:clear

echo "[4/15] Clearing view cache..."
php artisan view:clear

echo "[5/15] Clearing compiled services..."
php artisan clear-compiled

echo "[6/15] Optimizing autoloader..."
composer dump-autoload

echo "[7/15] Clearing bootstrap cache..."
php artisan optimize:clear

echo "[8/15] Recreating configuration cache..."
php artisan config:cache

echo "[9/15] Recreating route cache..."
php artisan route:cache

echo "[10/15] Recreating view cache..."
php artisan view:cache

echo "[11/15] Optimizing application..."
php artisan optimize

echo "[12/15] Clearing session files..."
rm -rf storage/framework/sessions/*

echo "[13/15] Clearing log files..."
rm -rf storage/logs/*.log

echo "[14/15] Clearing temporary files..."
rm -rf storage/framework/cache/*
rm -rf storage/framework/views/*

echo "[15/15] Setting proper permissions..."
chmod -R 775 storage
chmod -R 775 bootstrap/cache

echo
echo "========================================"
echo "    PROJECT RESET COMPLETED!"
echo "========================================"
echo
echo "Your Laravel project has been reset to a fresh state."
echo "All caches have been cleared and recreated."
echo




