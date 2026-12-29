#!/bin/sh
set -eu

if [ -z "${EDGE_SSH_KEY_B64:-}" ]; then
  echo "ERROR: EDGE_SSH_KEY_B64 is not set" >&2
  exit 1
fi

mkdir -p /root/.ssh
chmod 700 /root/.ssh
printf '%s' "${EDGE_SSH_KEY_B64}" | base64 -d > /root/.ssh/id_ed25519
chmod 600 /root/.ssh/id_ed25519

TARGET_HOST="${TUNNEL_HOST:-72.56.69.152}"
TARGET_USER="${TUNNEL_USER:-edgeproxy}"

(
  while true; do
    echo "[edge-tunnel] connecting to ${TARGET_USER}@${TARGET_HOST}:22..."
    ssh -N \
      -i /root/.ssh/id_ed25519 \
      -o StrictHostKeyChecking=no \
      -o UserKnownHostsFile=/dev/null \
      -o ExitOnForwardFailure=yes \
      -o ServerAliveInterval=15 \
      -o ServerAliveCountMax=3 \
      -o ConnectTimeout=10 \
      -L 127.0.0.1:14310:127.0.0.1:4310 \
      "${TARGET_USER}@${TARGET_HOST}" || true
    echo "[edge-tunnel] disconnected, reconnecting in 2s..."
    sleep 2
  done
) &

exec nginx -g "daemon off;"
