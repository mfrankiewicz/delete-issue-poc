# DELETE 413 PoC

## Setup

```bash
# Generate self-signed certificate
bash generate-certs.sh

# Add to /etc/hosts
echo "127.0.0.1 static.example.local" | sudo tee -a /etc/hosts

# Build and start
docker compose up --build
```

---

## Run not-working example

Exposed on port **8443**.

```bash
curl -k --request DELETE \
     --url 'https://static.example.local:8443' \
     --data-raw '{}'
```

Expected response:
```html
<html><body><h1>413 Payload Too Large</h1>
The request entity exceeds the maximum allowed.
</body></html>
```

---

## Run working example

Exposed on port **443**.

```bash
curl -k --request DELETE \
     --url 'https://static.example.local' \
     --data-raw '{}'
```

Expected response:
```json
{
    "status": "ok",
    "method": "DELETE",
    ...
}
```

---

## Changes

Both services build from the same `frontend/` image.  
`frontend-working` sets `APPLY_FIX=true` — `start.sh` patches the configs at container startup:

**`frontend/haproxy.cfg`**
```diff
- option httpclose
+ option http-server-close
```

**`frontend/sites-enabled/static.example.local.conf`**
```diff
  location / {
    proxy_pass            http://php;
+   proxy_http_version    1.1;
```
