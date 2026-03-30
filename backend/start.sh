#!/bin/bash
set -e

echo "[start] Starting php-fpm..."
mkdir -p /run/php-fpm
php-fpm -D --fpm-config /etc/php-fpm.conf

echo "[start] Starting nginx (foreground)..."
exec nginx -g 'daemon off;'
