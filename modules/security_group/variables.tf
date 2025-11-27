variable "name" {
  description = "Security group name"
  type        = string
}

variable "description" {
  description = "Security group description"
  type        = string
  default     = "Managed by Terraform"
}

variable "vpc_id" {
  description = "VPC id where the SG should be created"
  type        = string
  default     = ""
}

variable "ingress_rules" {
  description = "List of ingress rule objects"
  type = list(object({
    description      = optional(string)
    from_port        = number
    to_port          = number
    protocol         = string
    cidr_blocks      = optional(list(string), [])
    ipv6_cidr_blocks = optional(list(string), [])
    security_groups  = optional(list(string), [])
  }))
  default = []
}

variable "tags" {
  description = "Tags to attach to resources"
  type        = map(string)
  default     = {}
}
