#!/bin/sh
set -e
PORT="${PORT:-8080}"
UUID="${UUID:?UUID environment variable is required}"
WS_PATH="${WS_PATH:-/vless}"
mkdir -p /etc/sing-box
cat > /etc/sing-box/config.json <<EOF
{
  "log": {"level": "info"},
  "inbounds": [
    {
      "type": "vless",
      "tag": "vless-in",
      "listen": "0.0.0.0",
      "listen_port": ${PORT},
      "users": [{"uuid": "${UUID}", "flow": ""}],
      "transport": {"type": "ws", "path": "${WS_PATH}"}
    }
  ],
  "outbounds": [{"type": "direct", "tag": "direct"}]
}
EOF
exec sing-box run -c /etc/sing-box/config.json
