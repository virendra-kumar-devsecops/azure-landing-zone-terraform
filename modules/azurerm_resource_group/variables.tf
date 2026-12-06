variable "name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region (e.g., centralindia, eastus)"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Governance tags applied to the resource group"
}
