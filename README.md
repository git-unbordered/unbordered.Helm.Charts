# unbordered.Helm.Charts

Centralized, hardened Helm charts for all Unbordered microservices on Amazon EKS + Istio.

## Charts
- **`charts/unbordered-service`**: Generic microservice chart with non-root UID `10001`, read-only root filesystem, `/tmp` `emptyDir`, probes, ConfigMap env vars, Secret refs, HPA, PDB, and Istio `VirtualService` integration (`istio-system/main-gateway`).

## PR Quality Gate (`.github/workflows/helm-pr-gate.yml`)
Every PR to `main` automatically runs:
1. **`helm lint`** on all `charts/*`
2. **`helm unittest`** (`charts/unbordered-service/tests/`) verifying security contexts, mounts, ports, ConfigMaps, Istio VirtualService, HPA, and PDB
3. **Fairwinds Polaris** security & reliability audit (fails on any `danger` finding or score below `85`)

## Usage in CI/CD
Microservice deployments pull this repo directly via `git-unbordered/unbordered.GHA.Templates/.github/workflows/service-ci-cd.yml@main` (no OCI registry required).

## Local Validation
```bash
helm lint charts/unbordered-service
helm unittest charts/unbordered-service
helm template ledger charts/unbordered-service --set image.repository=example/ledger --set image.tag=1.0.0 | polaris audit --audit-path -
```
