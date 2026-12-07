#!/bin/sh
set -eu
cd "$(dirname "$0")"
case "${1:-rootless}" in
    rootless) ;;
    *) echo "Only rootless is supported" >&2; exit 64 ;;
esac
make clean
make package FINALPACKAGE=1 "PACKAGE_VERSION=${PACKAGE_VERSION:-5.2.0}"
