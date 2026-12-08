#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DIR="${1:-dist/airgap-bundle}"
TARGET_REGISTRY="${2:?Usage: $0 <bundle-dir> <target-registry>}"
CRANE_INSECURE="${CRANE_INSECURE:-true}"

while IFS=' ' read -r orig_img tar_path; do
  [ -z "${orig_img}" ] && continue
  repo_tag="${orig_img#*/}"
  if [[ "${orig_img}" != *"/"* ]]; then
    repo_tag="${orig_img}"
  fi
  echo "Loading ${tar_path} -> ${TARGET_REGISTRY}/${repo_tag}"
  if [[ "${CRANE_INSECURE}" == "true" ]]; then
    crane push --insecure "${BUNDLE_DIR}/${tar_path}" "${TARGET_REGISTRY}/${repo_tag}"
  else
    crane push "${BUNDLE_DIR}/${tar_path}" "${TARGET_REGISTRY}/${repo_tag}"
  fi
done < "${BUNDLE_DIR}/image-map.txt"
