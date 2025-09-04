variable "location" {
  type        = string
  description = "Azure region"
  default     = "uksouth"
}

variable "rg_name" {
  type        = string
  description = "Resource group name"
  default     = "NewResourceGroup"
}

variable "app_name" {
  type        = string
  description = "Web App name (must be globally unique within your subscription)"
  default     = "Web1-app-KM"
}

variable "dotnet_version" {
  type        = string
  description = "App runtime"
  default     = "6.0"
}

variable "sku_name" {
  type        = string
  description = "App Service Plan SKU"
  default     = "B1"
}
