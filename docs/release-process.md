# Release & Upgrade Process

## 1. Release Checklist

1. Ensure `charts/payment-api/images.txt` matches `helm template` (enforced by `.github/workflows/airgap-images-check.yml`).
2. Package the chart and build the offline bundle:

   ```bash
   ./scripts/build-airgap-bundle.sh
   ```

3. Sign `dist/airgap-bundle/SHA256SUMS` with Cosign (manual local key; CI keyless signing is planned):

   ```bash
   ./scripts/sign-bundle.sh dist/airgap-bundle cosign.key
   ```

4. Verify the signed bundle offline:

   ```bash
   ./scripts/verify-bundle.sh dist/airgap-bundle cosign.pub
   ```

5. Load the offline image tarballs into the target private registry:

   ```bash
   ./scripts/load-airgap-bundle.sh dist/airgap-bundle localhost:5000
   ```

6. Tag `vX.Y.Z` on `main` and publish the GitHub Release with `SHA256SUMS`, `SHA256SUMS.cosign.bundle`, `cosign.pub`, and the CycloneDX SBOM (`payment-api-runtime.cdx.json`).

---

## 2. N-1 to N Upgrade Test Procedure

Before promoting a new chart version `N` (e.g., `0.2.0`), run this manual in-place upgrade check from version `N-1` (e.g., `0.1.0`).

### 2.1 Install Version N-1 (Baseline)

```bash
helm install payment-api oci://ghcr.io/gauravghodevs/charts/payment-api \
  --version 0.1.0 \
  --namespace payment-api-upgrade --create-namespace \
  --wait --timeout 120s

kubectl get pods -n payment-api-upgrade
```

### 2.2 Upgrade to Version N

```bash
helm upgrade payment-api charts/payment-api \
  --namespace payment-api-upgrade \
  --wait --atomic --timeout 120s
```

### 2.3 Verification Criteria

- **Pre-upgrade hook:** Confirm the `pre-upgrade` hook Job ran and succeeded before the Deployment rolled out (`kubectl get jobs -n payment-api-upgrade`). The current hook demonstrates Helm hook ordering and cleanup; production hooks should validate schema/migration state and version skew.
- **Revision & status:** `helm history payment-api -n payment-api-upgrade` shows Revision 1 (`superseded`) and Revision 2 (`deployed`).
- **Zero-downtime health:** `kubectl rollout status deployment/payment-api -n payment-api-upgrade` completes with startup, readiness, and liveness probes passing.

### 2.4 Rollback Verification (N back to N-1)

```bash
helm rollback payment-api 1 --namespace payment-api-upgrade --wait --timeout 120s
helm history payment-api -n payment-api-upgrade
```

Confirm Revision 3 is `deployed` with the N-1 chart version and pods return to `Ready`.

### 2.5 Cleanup

```bash
helm uninstall payment-api -n payment-api-upgrade
kubectl delete namespace payment-api-upgrade
```
