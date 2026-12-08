#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DIR="${1:-dist/airgap-bundle}"
KEY_PATH="${2:-cosign.key}"

cosign sign-blob --key "${KEY_PATH}" \
  --bundle "${BUNDLE_DIR}/SHA256SUMS.cosign.bundle" \
  -y "${BUNDLE_DIR}/SHA256SUMS"

echo "Signed ${BUNDLE_DIR}/SHA256SUMS -> ${BUNDLE_DIR}/SHA256SUMS.cosign.bundle"
