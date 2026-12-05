#!/usr/bin/env bash
set -euo pipefail

CHART_DIR="${1:-charts/payment-api}"
OUT_DIR="${2:-dist/airgap-bundle}"

rm -rf "${OUT_DIR}"
mkdir -p "${OUT_DIR}/images" "${OUT_DIR}/charts"

echo "==> 1. Generating images.txt from helm template..."
helm template payment-api "${CHART_DIR}" \
  | awk '/^[[:space:]]*image:/ { gsub(/"/, "", $2); print $2 }' \
  | sort -u > "${OUT_DIR}/images.txt"

cp "${OUT_DIR}/images.txt" "${CHART_DIR}/images.txt"
cat "${OUT_DIR}/images.txt"

echo "==> 2. Packaging Helm chart..."
helm package "${CHART_DIR}" --destination "${OUT_DIR}/charts"

echo "==> 3. Mirroring images to local tarballs via crane..."
: > "${OUT_DIR}/image-map.txt"
while IFS= read -r img; do
  [ -z "${img}" ] && continue
  safe_name="$(echo "${img}" | tr '/:' '__').tar"
  echo "Pulling ${img} -> images/${safe_name}"
  crane pull "${img}" "${OUT_DIR}/images/${safe_name}"
  echo "${img} images/${safe_name}" >> "${OUT_DIR}/image-map.txt"
done < "${OUT_DIR}/images.txt"

echo "==> 4. Writing SHA256SUMS..."
(
  cd "${OUT_DIR}"
  find images charts -type f | sort | xargs sha256sum > SHA256SUMS
  sha256sum images.txt image-map.txt >> SHA256SUMS
)

echo "Air-gap bundle built in ${OUT_DIR}"
