#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DIR="${1:-dist/airgap-bundle}"
PUB_KEY="${2:-cosign.pub}"

echo "==> 1. Verifying Cosign bundle on SHA256SUMS..."
cosign verify-blob \
  --key "${PUB_KEY}" \
  --bundle "${BUNDLE_DIR}/SHA256SUMS.cosign.bundle" \
  --offline \
  "${BUNDLE_DIR}/SHA256SUMS"

echo "==> 2. Verifying file checksums..."
(cd "${BUNDLE_DIR}" && sha256sum -c SHA256SUMS)

echo "Bundle verification PASSED."
