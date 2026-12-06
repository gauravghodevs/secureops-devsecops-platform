output "resource_group_name" {
  value       = azurerm_resource_group.this.name
  description = "Resource group hosting AKS and ACR."
}

output "aks_cluster_name" {
  value       = azurerm_kubernetes_cluster.this.name
  description = "Provisioned AKS cluster name."
}

output "acr_login_server" {
  value       = azurerm_container_registry.this.login_server
  description = "ACR login server URL for air-gap/private image pulls."
}

output "aks_kubelet_identity_object_id" {
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
  description = "Kubelet managed identity granted AcrPull on ACR."
}
