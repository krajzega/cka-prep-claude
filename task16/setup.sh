#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
mkdir -p /opt/t16; rm -f /opt/t16/*
echo "Gotowe: katalog /opt/t16 jest pusty."
