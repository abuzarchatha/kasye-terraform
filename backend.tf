# Backend is configured via CI / terraform init -backend-config arguments
# Example usage (locally):
# terraform init -backend-config="bucket=MY_BUCKET" -backend-config="key=envs/dev/terraform.tfstate" -backend-config="region=us-east-1" -backend-config="dynamodb_table=MY_LOCK_TABLE"

terraform {
  backend "s3" {
    # bucket         = "<YOUR_S3_BUCKET>"
    # key            = "envs/dev/terraform.tfstate"
    # region         = "<AWS_REGION>"
    # dynamodb_table = "<DYNAMODB_LOCK_TABLE>"
    # encrypt        = true
  }
}
