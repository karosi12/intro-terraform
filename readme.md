## Introduction To Terraform 


## What is terraform
Terraform is an infrastruction as a code tool used to provision resources on the cloud

## Technologies Used
- Terraform (Iac) to provision the infrastructure
- Core resources: S3

## Requirements
-   Inside infra, create a variable file terraform.tfvars with below sample data
```
secret_key            = "<AWS_SECRET_ACCESS_KEY>"
access_key            = "<AWS_ACCESS_KEY>"
region                = "<AWS_REGION>"
bucket_name           = "sample"
environment           = "dev"
```

## Terraform command
- To Provision the resource use the following command
```
terraform init
terraform plan -out=intro.tfplan # To dry-run before apply the changes
terraform apply "intro.tfplan" # An instruction will be given to enter y for yes
terraform apply -auto-approve intro.tfplan # This command is use to provision without typing the yes/y key word
```

## Troubleshooting
- Common fixes:
  - Re-run `terraform init -upgrade`
  - Refresh state: `terraform refresh`
  - Validate syntax: `terraform validate`
  - Format files: `terraform fmt -recursive`

## Contact info
- You can reach me via email for more clarification <adekayor@gmail.com>