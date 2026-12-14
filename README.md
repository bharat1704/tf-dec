# Multi-Automation Infrastructure (Terraform)

Modular AWS infrastructure automation repository organized into reusable Terraform modules, a remote-state bootstrap stack, and isolated environment entrypoints (`dev` and `prod`).

## Repository Layout

```text
.
├── .github/workflows/
│   └── terraform.yml           # CI/CD pipeline (PR plan, main apply, manual multi-account dispatch)
├── accounts/
│   ├── primary/                # Per-account backend & tfvars overrides (dev/prod)
│   └── secondary/              # Additional AWS account overrides using the same codebase
├── bootstrap/                  # One-time remote state automation (S3 + DynamoDB + KMS)
├── modules/
│   ├── networking/             # VPC, public/private/DB subnets, NAT, VPC Flow Logs
│   ├── security-iam/           # KMS CMK, GitHub OIDC CI/CD role, app IAM roles
│   ├── storage-rds/            # Encrypted S3 bucket + RDS PostgreSQL (Secrets Manager)
│   ├── compute-ecs/            # ECS Fargate cluster, ALB, task/service, autoscaling
│   ├── observability/          # CloudWatch dashboard, metric alarms, SNS alerts
│   └── platform-stack/         # Composite module wiring all automations together
├── environments/
│   ├── dev/                    # Dev environment stack & backend config
│   └── prod/                   # Prod environment stack & backend config
└── Makefile                    # Helper commands for fmt, validate, plan, apply
```

## Quick Start

### 1. Bootstrap Remote State (One-time)

```bash
cd bootstrap
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

Note the output `state_bucket_name`, `lock_table_name`, and `kms_key_arn`, then update `environments/<env>/backend.hcl`.

### 2. Deploy an Environment (`dev` or `prod`)

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
cp backend.hcl.example backend.hcl
terraform init -backend-config=backend.hcl
terraform plan
terraform apply
```

Or using `make`:

```bash
make fmt
make validate ENV=dev
make plan ENV=dev
```

## Included Automations

1. **Remote State Bootstrap (`bootstrap/`)**: Versioned, KMS-encrypted S3 state bucket with public access blocked, lifecycle cleanup, and DynamoDB locking table.
2. **Networking (`modules/networking`)**: Multi-AZ VPC with public, private application, and isolated database subnets, single or HA NAT Gateways, default SG lockdown, and VPC Flow Logs.
3. **Security & IAM (`modules/security-iam`)**: Customer-managed KMS key with automatic rotation, GitHub Actions OIDC provider & deploy role, and ECS execution/task IAM roles.
4. **Storage & Database (`modules/storage-rds`)**: KMS-encrypted S3 bucket with lifecycle policies, and Multi-AZ-capable RDS PostgreSQL with Secrets Manager-managed credentials.
5. **Compute & Ingress (`modules/compute-ecs`)**: ECS Fargate cluster with Container Insights, Application Load Balancer, target group health checks, and CPU/memory target-tracking autoscaling.
6. **Observability (`modules/observability`)**: CloudWatch dashboard and metric alarms (ALB 5xx, ECS CPU/Memory, RDS CPU/Storage) routed to an SNS alert topic.

## CI/CD Pipeline

[.github/workflows/terraform.yml](.github/workflows/terraform.yml) automates formatting, validation, planning, and applying using **GitHub Actions OIDC** (no static AWS access keys):

- **Pull Requests**: Runs `terraform fmt -check`, `terraform validate` across all modules/environments, and posts the `terraform plan` output as a PR comment.
- **Push to `main`**: Automatically applies `primary/dev` after validation.
- **Manual (`workflow_dispatch`)**: Choose `account` (`primary` / `secondary`), `environment` (`dev` / `prod`), and `action` (`plan` / `apply`), gated by GitHub Environment protection rules (e.g., required reviewers for `prod`).

Configure these **GitHub Environment Variables** per `<account>-<environment>` (e.g. `primary-dev`, `primary-prod`, `secondary-dev`):

- `AWS_ROLE_ARN` — IAM role ARN assumed via GitHub OIDC
- `AWS_REGION` — Target AWS region (e.g. `us-east-1`)
- `TF_STATE_BUCKET` — S3 bucket for remote state
- `TF_STATE_KMS_KEY_ID` — (Optional) KMS key ARN for state encryption

## Running Against Different AWS Accounts (Same Codebase)

You do **not** need to duplicate `modules/` or `environments/` for additional AWS accounts:

1. **Isolated State per Account**: `environments/dev` and `environments/prod` declare an empty `backend "s3" {}`. Pass a per-account backend config (e.g. [accounts/secondary/dev.backend.hcl.example](accounts/secondary/dev.backend.hcl.example)) with a unique state `key` (or separate account state bucket) and `use_lockfile = true`.
2. **Per-Account Variables**: Pass a per-account `.tfvars` file (e.g. [accounts/secondary/dev.tfvars.example](accounts/secondary/dev.tfvars.example)):
   ```bash
   terraform -chdir=environments/dev init -reconfigure -backend-config=../../accounts/secondary/dev.backend.hcl
   terraform -chdir=environments/dev plan -var-file=../../accounts/secondary/dev.tfvars
   ```
3. **Cross-Account Auth (Two Options)**:
   - **Direct OIDC per account (recommended)**: Create an OIDC deploy role in each target AWS account and set `AWS_ROLE_ARN` in each GitHub Environment.
   - **Hub-and-spoke `assume_role`**: Keep one OIDC role in a central CI/CD account and set `assume_role_arn = "arn:aws:iam::<TARGET_ACCOUNT_ID>:role/<DEPLOY_ROLE>"` in that account's `.tfvars`.
4. **No Naming Collisions**: Account-global resources (such as S3 buckets in `modules/storage-rds`) automatically include `data.aws_caller_identity.current.account_id` and `data.aws_region.current.name` in their names.
