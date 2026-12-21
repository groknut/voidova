#!/bin/bash
set -euo pipefail

ARCH="${1:-x86_64}"
VOID_PACKAGES_DIR="/workspace/void-packages"
PACKAGES_DIR="/workspace/packages"

cd "${VOID_PACKAGES_DIR}"

for pkg in "${PACKAGES_DIR}"/*/; do
    pkg_name=$(basename "${pkg}")
    mkdir -p "srcpkgs/${pkg_name}"
    cp -r "${pkg}"* "srcpkgs/${pkg_name}/"
done

for pkg in "${PACKAGES_DIR}"/*/; do
    pkg_name=$(basename "${pkg}")
    echo "=== Building ${pkg_name} for ${ARCH} ==="
    ./xbps-src pkg -Q "${pkg_name}"
done
