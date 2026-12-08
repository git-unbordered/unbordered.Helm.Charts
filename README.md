# unbordered.Helm.Charts

Centralized, hardened Helm charts for all Unbordered microservices on Amazon EKS + Istio.

## Charts
- **`charts/unbordered-service`**: Generic microservice chart with non-root UID `10001`, read-only root filesystem, `/tmp` `emptyDir`, probes, ConfigMap env vars, Secret refs, HPA, PDB, and Istio `VirtualService` integration (`istio-system/main-gateway`).

## Publishing to AWS ECR OCI
Pushing changes to `main` (or running `.github/workflows/publish-charts.yml`) packages every chart in `charts/*` and publishes it to AWS ECR as an OCI artifact:
```text
oci://<AWS_ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/charts/unbordered-service
```

## Local Validation
```bash
helm lint charts/unbordered-service
helm template ledger charts/unbordered-service --set image.repository=example/ledger --set istio.enabled=true --set istio.hosts[0]=ledger.unbordered.in
```
