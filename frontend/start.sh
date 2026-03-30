#!/bin/bash
set -e

if [ "${APPLY_FIX}" = "true" ]; then
    echo "[fix] Applying fix 1/2: haproxy.cfg — option httpclose -> option http-server-close"
    sed -i 's/option httpclose/option http-server-close/' /etc/haproxy/haproxy.cfg

    echo "[fix] Applying fix 2/2: static.example.local.conf — adding proxy_http_version 1.1"
    sed -i '/proxy_pass.*http:\/\/php/a\    proxy_http_version    1.1;' \
        /etc/nginx/sites-enabled/static.example.local.conf
fi

echo "[start] Starting HAProxy..."
haproxy -f /etc/haproxy/haproxy.cfg -D

echo "[start] Starting nginx (foreground)..."
exec nginx -g 'daemon off;'
