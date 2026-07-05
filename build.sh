#!/bin/bash
set -e
cd "$(dirname "$0")"
BASE_DIR="$(pwd)"
PKG_NAME="debian-iso-remaster"
VERSION="1.0.0"
ARCH="all"
PKG_ROOT="${BASE_DIR}/${PKG_NAME}-${VERSION}"
dpkg-deb --build "${PKG_ROOT}" "${BASE_DIR}/${PKG_NAME}_${VERSION}_${ARCH}.deb"
echo "Built: ${BASE_DIR}/${PKG_NAME}_${VERSION}_${ARCH}.deb"
