variable "bucket_name" {
  description = "S3 bucket name for tfstate"
  type        = string
}

variable "dynamodb_table" {
  description = "DynamoDB table name for state locking"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

provider "aws" {
  region = var.aws_region
}

module "backend" {
  source             = "../../modules/backend"
  bucket_name        = var.bucket_name
  dynamodb_table_name = var.dynamodb_table
  region             = var.aws_region
}

output "bucket" {
  value = module.backend.bucket
}

output "dynamodb_table" {
  value = module.backend.dynamodb_table
}
