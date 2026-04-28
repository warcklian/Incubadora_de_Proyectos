#!/usr/bin/env sh
# Túnel HTTPS público (Quick Tunnel) hacia Ollama en localhost.
# Uso desde la carpeta del proyecto:
#   sh scripts/cloudflared_tunnel.sh

set -e
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROJECT_ROOT=$(dirname "$SCRIPT_DIR")
ENV_FILE="$PROJECT_ROOT/.env"

PORT=11434
if [ -f "$ENV_FILE" ]; then
  # shellcheck disable=SC1090
  set -a
  . "$ENV_FILE"
  set +a
fi
if [ -n "${TUNNEL_LOCAL_PORT:-}" ]; then
  PORT="$TUNNEL_LOCAL_PORT"
elif [ -n "${OLLAMA_HOST_PORT:-}" ]; then
  PORT="$OLLAMA_HOST_PORT"
fi

LOCAL_URL="http://127.0.0.1:$PORT"
echo "Iniciando Quick Tunnel hacia $LOCAL_URL"
echo "Copia la URL https://....trycloudflare.com en el editor: Settings > Models > Base URL .../v1"
exec cloudflared tunnel --url "$LOCAL_URL"
