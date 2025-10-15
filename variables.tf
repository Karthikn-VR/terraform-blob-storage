variable "resource_group_name" {
  type = string
  description = "Resource group name"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "storage_account_name" {
  type = string
  description = "Unique storage account name (3-24 lowercase letters and numbers)"
}

variable "replication_type" {
  type    = string
  default = "LRS"
}

variable "account_tier" {
  type    = string
  default = "Standard"
}

variable "containers" {
  type    = list(string)
  default = ["images", "files"]
}

variable "container_access_type" {
  type    = string
  default = "private"
}

variable "tags" {
  type = map(string)
  default = {
    environment = "dev"
    owner       = "karthik"
  }
}
