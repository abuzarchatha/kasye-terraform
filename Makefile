fmt:
	terraform fmt -recursive

init:
	terraform init -backend-config="bucket=${TF_BACKEND_BUCKET}" -backend-config="key=${TF_BACKEND_KEY}" -backend-config="region=${AWS_REGION}" -backend-config="dynamodb_table=${TF_DYNAMODB_TABLE}"

plan:
	terraform plan

apply:
	terraform apply -auto-approve

validate:
	terraform validate

check-fmt:
	terraform fmt -check -recursive
