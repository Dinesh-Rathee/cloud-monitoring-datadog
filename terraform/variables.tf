variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}


variable "location" {
  description = "Region for all resources"
  type        = string
  default     = "Central India"
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
  default     = "dinesh"
}
