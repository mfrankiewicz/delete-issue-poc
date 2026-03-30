#!/bin/bash
set -e

if [ "${APPLY_FIX}" = "true" ]; then
    echo "[fix] haproxy.cfg — option httpclose -> option http-server-close"
    sed -i 's/option httpclose/option http-server-close/' /etc/haproxy/haproxy.cfg
fi

echo "[start] Starting HAProxy..."
haproxy -f /etc/haproxy/haproxy.cfg -D

echo "[start] Starting nginx (foreground)..."
exec nginx -g 'daemon off;'
