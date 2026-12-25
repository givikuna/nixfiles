#!/usr/bin/env bash

set -euo pipefail

case "${1:-}" in
  -enter|enter)
    host="${2:?usage: seraphim -enter <host> [command...]}"
    shift 2
    exec ssh "$host" "$@"
    ;;
  ssh)
    shift
    exec ssh "$@"
    ;;
  *)
    echo "usage: seraphim -enter <host> [command...]" >&2
    exit 1
    ;;
esac
