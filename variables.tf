variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "East US"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}