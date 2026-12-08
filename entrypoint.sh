#!/bin/sh
set -e

PORT="${PORT:-8000}"
echo "[entry] PORT=${PORT}"

sed "s/__PORT__/${PORT}/g" /etc/xray/config.template.json > /etc/xray/config.json
echo "[entry] --- config ---"
cat /etc/xray/config.json
echo "[entry] --- starting xray ---"

XRAY_BIN=""
for p in /usr/bin/xray /usr/local/bin/xray /opt/xray/xray /xray; do
  if [ -x "$p" ]; then XRAY_BIN="$p"; break; fi
done
if [ -z "$XRAY_BIN" ]; then
  XRAY_BIN="$(command -v xray || true)"
fi
if [ -z "$XRAY_BIN" ]; then
  echo "[entry] ERROR: xray binary not found"; ls -la /usr/bin | head -30; exit 1
fi
echo "[entry] using $XRAY_BIN"
exec "$XRAY_BIN" run -c /etc/xray/config.json
