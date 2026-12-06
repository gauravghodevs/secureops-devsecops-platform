# AKS + ACR Terraform Module

> **Status: Validated, not applied.**
> Verified via `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate`. No live Azure resources have been provisioned.

## Resources
- `azurerm_resource_group`
- `azurerm_container_registry` (`admin_enabled = false`)
- `azurerm_kubernetes_cluster` (SystemAssigned identity, Azure CNI + Calico `network_policy`)
- `azurerm_role_assignment` (least-privilege `AcrPull` for AKS kubelet identity)

## Validation
```bash
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
```
```
