# xray-relay

VLESS + XHTTP relay, portable to any TLS-terminating PaaS (Hostless / Render / Koyeb).

- Transport: XHTTP (path must end with `/`)
- Port: reads `$PORT` env var injected by the platform
- TLS: terminated by platform, server side uses `security: none`
- UUID: `5d3e2413-3ee8-4040-a024-210a3ac04eda`
- Path: `/xh4k9/`

Client link template:

```
vless://5d3e2413-3ee8-4040-a024-210a3ac04eda@DOMAIN:443?encryption=none&security=tls&sni=DOMAIN&fp=chrome&type=xhttp&host=DOMAIN&path=%2Fxh4k9%2F&mode=auto#Hostless-XHTTP
```
