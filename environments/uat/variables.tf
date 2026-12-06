variable "environment" {
  type    = string
  default = "uat"
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.20.0.0/16"]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "uat"
    ManagedBy   = "Terraform"
    Owner       = "DevSecOps"
  }
}
