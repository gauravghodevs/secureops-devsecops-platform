variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group."
}

variable "location" {
  type        = string
  description = "Azure region for AKS and ACR."
  default     = "centralindia"
}

variable "cluster_name" {
  type        = string
  description = "AKS cluster name."
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix for the AKS API server."
}

variable "acr_name" {
  type        = string
  description = "Globally unique alphanumeric name for Azure Container Registry."
}

variable "kubernetes_version" {
  type        = string
  description = "AKS Kubernetes version."
  default     = "1.30"
}

variable "node_count" {
  type        = number
  description = "Initial node count for the default system node pool."
  default     = 2
}

variable "node_vm_size" {
  type        = string
  description = "VM size for the default node pool."
  default     = "Standard_D2s_v3"
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all resources."
  default     = {}
}

variable "authorized_ip_ranges" {
  type        = list(string)
  description = "CIDR ranges permitted to reach the AKS API server."
  default     = ["10.0.0.0/24"]
}

variable "authorized_ip_ranges" {
  type        = list(string)
  description = "CIDR ranges permitted to reach the AKS API server."
  default     = ["10.0.0.0/24"]
}
