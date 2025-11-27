variable "ssh_allowed_cidrs" {
  description = "List of CIDR blocks allowed to SSH into resources (e.g., ['203.0.113.5/32'])"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# Example: create a security group with SSH ingress
module "ssh_sg" {
  source      = "../../modules/security_group"
  name        = "dev-ssh-sg"
  description = "Allow SSH from configured IPs"
  vpc_id      = "" # set your VPC ID if needed
  ingress_rules = [
    {
      description = "ssh from allowed CIDRs"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = var.ssh_allowed_cidrs
    }
  ]
  tags = {
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}
