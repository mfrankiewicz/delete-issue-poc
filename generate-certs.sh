#!/bin/bash
set -e

CERTS_DIR="$(dirname "$0")/certs"
DOMAIN="static.example.local"
DAYS=825

mkdir -p "$CERTS_DIR"

echo "[cert] Generating self-signed cert for $DOMAIN (valid for $DAYS days)..."

openssl req -x509 -nodes \
    -days "$DAYS" \
    -newkey rsa:2048 \
    -keyout "$CERTS_DIR/$DOMAIN.key" \
    -out    "$CERTS_DIR/$DOMAIN.crt" \
    -subj   "/C=PL/ST=Mazowieckie/L=Warszawa/O=Dev/OU=PoC/CN=$DOMAIN" \
    -addext "subjectAltName=DNS:$DOMAIN,DNS:www.$DOMAIN"

chmod 600 "$CERTS_DIR/$DOMAIN.key"
chmod 644 "$CERTS_DIR/$DOMAIN.crt"

echo "[cert] Done:"
echo "  Key:  $CERTS_DIR/$DOMAIN.key"
echo "  Cert: $CERTS_DIR/$DOMAIN.crt"
echo ""
openssl x509 -in "$CERTS_DIR/$DOMAIN.crt" -noout -text \
    | grep -E "(Subject:|Subject Alternative|Not Before|Not After)"
