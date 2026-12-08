#!/bin/sh
set -e

# Hostless 注入 PORT 环境变量，xray 需要把端口写进配置
PORT="${PORT:-10000}"
echo "[entry] listening on port ${PORT}"

sed "s/__PORT__/${PORT}/g" /etc/xray/config.template.json > /etc/xray/config.json

echo "[entry] config written:"
cat /etc/xray/config.json

if [ -x /usr/local/bin/xray ]; then
    exec /usr/local/bin/xray run -c /etc/xray/config.json
else
    exec xray run -c /etc/xray/config.json
fi