#!/bin/sh
set -eu

if [ -z "${PROXY_SECRET:-}" ]; then
  echo "ERROR: PROXY_SECRET is not set" >&2
  exit 1
fi

chisel server --host 127.0.0.1 --port 18080 --reverse --auth "edge:${PROXY_SECRET}" &
exec nginx -g "daemon off;"
