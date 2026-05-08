# azure-infra-baseline — variables.tf

variable "project" {
  description = "Short project identifier used in resource naming"
  type        = string
  default     = "infra"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod"
  }
}

variable "location" {
  description = "Azure region to deploy resources into"
  type        = string
  default     = "westus2"
}

variable "location_short" {
  description = "Short location code used in resource naming (e.g. wus2)"
  type        = string
  default     = "wus2"
}

variable "owner" {
  description = "Owner tag applied to all resources"
  type        = string
  default     = "platform-team"
}

variable "vnet_cidr" {
  description = "Address space for the virtual network"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidrs" {
  description = "CIDR blocks for each subnet"
  type = object({
    management = string
    workloads  = string
    dmz        = string
  })
  default = {
    management = "10.10.0.0/24"
    workloads  = "10.10.1.0/24"
    dmz        = "10.10.2.0/24"
  }
}

variable "trusted_mgmt_cidr" {
  description = "Source IP range allowed to RDP/SSH into the management subnet (e.g. your office or VPN egress IP)"
  type        = string
  default     = "10.0.0.0/8"  # restrict this to your actual trusted range in production
}
