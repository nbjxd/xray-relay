# xray-relay

Xray VLESS + XHTTP relay for Render free tier.

- Transport: XHTTP (path must end with `/`)
- Port: 10000 (Render default)
- TLS: terminated by Render/Cloudflare, so server side uses `security: none`

Client link:

```
vless://5d3e2413-3ee8-4040-a024-210a3ac04eda@SERVICE.onrender.com:443?encryption=none&security=tls&sni=SERVICE.onrender.com&fp=chrome&type=xhttp&host=SERVICE.onrender.com&path=%2Fxh4k9%2F&mode=auto#Render-XHTTP
```
