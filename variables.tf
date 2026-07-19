variable "region" {
  description = "region details"
  type        = string
  default     = "us-east-1"
}

variable "tags" {
  description = "default tags"
  type        = map(string)
  default = {
    "Createdby" = "Terraform"
  }
}

variable "application" {
  description = "Application tag value for the EC2 instance. Minimum of 8 characters."
  type        = string

  validation {
    condition     = length(var.application) > 7
    error_message = "application value should be minimum of 8 characters"
  }
}

variable "environment" {
  description = "Environment of the EC2 instance. Possible values: 'Dev','Qa','Stage','PreProd','Production'"
  type        = string
  default     = "Dev"

  validation {
    condition     = contains(["Dev", "Qa", "Stage", "PreProd", "Production"], var.environment)
    error_message = "Environment should be 'Dev','Qa','Stage','PreProd','Production'"
  }
}

variable "application_code" {
  description = "Application code for the EC2 instance. Minimum of 8 characters."
  type        = string

  validation {
    condition     = length(var.application_code) > 3
    error_message = "application code should be minimum of 4 characters"
  }
}

variable "environment_code" {
  description = "Environment code for the EC2 instance. Possible values: 'Dev','Qa','Stage','PreProd','Production'"
  type        = string
  default     = "Dev"

  validation {
    condition     = length(var.environment_code) > 2
    error_message = "Environment code should be 'A1','S1','S2','SX','P1','P2','PX','PR','PD'"
  }
}

variable "project" {
  description = "Project for which EC2 instance is being created"
  type        = string
  default     = ""

  validation {
    condition     = length(var.project) > 7 || var.project == ""
    error_message = "Project value should be minimum of 8 characters or empty"
  }
}

variable "owner" {
  description = "Email address of the EC2 instance owner."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9._%+-]+@veen\\.com$", var.owner))
    error_message = "Owner email must be a valid @veen.com address."
  }
}

variable "app_owner" {
  description = "Email address of the application owner."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9._%+-]+@veen\\.com$", var.app_owner))
    error_message = "Application owner email must be a valid @veen.com address."
  }
}

variable "description" {
  description = "Description for which SG is being created"
  type        = string
}

variable "availability_zone" {
  type    = string
  default = "us-east-1a"
}

variable "required_vpc_name" {
  description = "vpc name"
  type        = string
  default     = "MANAGEMENT_VPC"

  validation {
    condition     = length(trimspace(var.required_vpc_name)) > 0
    error_message = "required_vpc_name cannot be empty."
  }

  validation {
    condition     = contains(["MANAGEMENT_VPC", "DEV_VPC", "STAGE_VPC", "PREPROD_VPC", "PRODUCTION_VPC"], var.required_vpc_name)
    error_message = "VPC name should be one of the allowed values."
  }
}

variable "security_groups" {
  description = "Security Group to be included on the EC2 instance."
  type        = list(any)
  default     = []
}

variable "ingress_rules" {
  description = "List of ingress rules"
  type = list(object({
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_ipv4   = optional(string)
    description = optional(string)
  }))
  default = []
}

variable "egress_rules" {
  description = "List of egress rules"
  type = list(object({
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_ipv4   = optional(string)
    description = optional(string)
  }))
  default = [
    {
      protocol  = "-1"
      from_port = 0
      to_port   = 0
      cidr_ipv4 = "0.0.0.0/0"
    }
  ]
}