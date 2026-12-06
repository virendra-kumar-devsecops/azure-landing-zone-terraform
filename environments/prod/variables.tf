variable "environment" {
  type    = string
  default = "prod"
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.30.0.0/16"]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "prod"
    ManagedBy   = "Terraform"
    Owner       = "DevSecOps"
  }
}
