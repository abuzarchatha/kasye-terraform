# kasye-terraform — Terraform AWS Security Group example

Yeh repository ek chhota example hai jo:

- AWS par ek Security Group module provide karta hai
- Aapko dikhata hai kaise remote state ko S3 + DynamoDB lock mein store karna hai
- GitHub Actions workflows mawjood hain taake PRs par terraform fmt, tflint, validate aur plan chal sakein

Yeh project beginners ke liye seedha use karne layak hai — aap module ko apne VPC/ENVs mein point kar sakte hain.

Key features:
- Modular `modules/security_group` — SSH (port 22) enabled via variable
- `envs/bootstrap` — example to create S3 bucket + DynamoDB table for remote state
- `envs/dev` — example environment that uses `modules/security_group`
- GitHub Actions: `terraform-pr.yml` (PR checks) and `terraform-apply.yml` (apply on main)

Quick start (local):
1. Ensure you have AWS credentials on your machine (AWS CLI / env vars) and Terraform installed.
2. If you need remote backend, create S3 bucket + DynamoDB (see Bootstrapping below).
3. Copy `envs/dev/terraform.tfvars.example` → `envs/dev/terraform.tfvars` and edit values.
4. From repo root, change into desired env and run:

```powershell
cd envs\dev
terraform init -backend=false # use -backend-config when you want to point to the S3 backend
terraform plan -var-file=terraform.tfvars
```

Bootstrapping backend (recommended for remote state):
1. Use the bootstrap module to create the bucket + DynamoDB table:

```powershell
cd envs\bootstrap
terraform init
terraform apply -auto-approve -var 'bucket_name=my-unique-tfstate-bucket' -var 'dynamodb_table=my-tf-lock'
```

2. Configure backend either locally via `terraform init -backend-config=...` or set GitHub Secrets (recommended for CI).

GitHub secrets required for apply (on `main`):
- `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION` — for AWS provider inside CI
- `TF_BACKEND_BUCKET`, `TF_BACKEND_KEY`, `TF_DYNAMODB_TABLE` — to configure `terraform init` in the workflow
- `SSH_IP_CIDR` — your public IP in CIDR form (e.g. `203.0.113.5/32`) — used to pass SSH allow-lists to `terraform plan` and `terraform apply`

CI behavior:
- On a PR: the workflow will run `terraform fmt -check`, `tflint`, `terraform validate` and `terraform plan` — if you provide `SSH_IP_CIDR` as a secret it will include it as the allowed SSH CIDR in the plan.
- On merge to `main`: a workflow runs `terraform init` (using backend config from secrets) and `terraform apply` with the `SSH_IP_CIDR` secret.

Security note: do not store permanent credentials in repo files — use short-lived credentials or GitHub Secrets.

If you want, I can now:
- Initialize the repo to use an S3 backend (I can write a sample `backend.tf` with placeholders),
- Create an example PR step that posts the plan as a comment (advanced), or
- Walk you through setting GitHub secrets and running the bootstrap step.

Roman/Urdu short guidance:
"Agar aap chahte hain ke sirf aapki IP se SSH allow ho — apni public IP `SSH_IP_CIDR` secret mein daal dijiye. PR par plan chalayega. Merge karne par apply ho jayega (agar aap apply workflow enable karenge)."

