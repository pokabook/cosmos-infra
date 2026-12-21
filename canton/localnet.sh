#!/usr/bin/env bash
set -euo pipefail

: "${LOCALNET_DIR:?set LOCALNET_DIR to splice-node/docker-compose/localnet}"
export LOCALNET_DIR
export IMAGE_TAG="${IMAGE_TAG:-0.11.0}"
HERE="$(cd "$(dirname "$0")" && pwd)"
export MONITORING_DIR="$HERE/monitoring"

compose() {
  docker compose \
    --env-file "$LOCALNET_DIR/compose.env" \
    --env-file "$LOCALNET_DIR/env/common.env" \
    -f "$LOCALNET_DIR/compose.yaml" \
    -f "$LOCALNET_DIR/resource-constraints.yaml" \
    -f "$HERE/compose-monitoring.yaml" \
    --profile sv --profile app-provider --profile app-user \
    "$@"
}

case "${1:-}" in
  up) compose up -d ;;
  down) compose down -v ;;
  status) compose ps --format 'table {{.Name}}\t{{.Status}}' ;;
  *) echo "usage: $0 up|down|status" >&2; exit 1 ;;
esac
