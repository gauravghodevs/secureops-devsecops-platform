#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DIR="${1:-dist/airgap-bundle}"
TARGET_REGISTRY="${2:?Usage: $0 <bundle-dir> <target-registry>}"
CRANE_FLAGS="${CRANE_FLAGS:---insecure}"

while read -r orig_img tar_path; do
  [ -z "${orig_img}" ] && continue
  repo_tag="${orig_img#*/}"
  [[ "${orig_img}" != *"/"* ]] && repo_tag="${orig_img}"
  echo "Loading ${tar_path} -> ${TARGET_REGISTRY}/${repo_tag}"
  crane push ${CRANE_FLAGS} "${BUNDLE_DIR}/${tar_path}" "${TARGET_REGISTRY}/${repo_tag}"
done < "${BUNDLE_DIR}/image-map.txt"
