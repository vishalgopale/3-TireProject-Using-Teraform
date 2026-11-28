# Highly Available AWS 3-Tier Architecture with Terraform

## Architecture
- **Presentation/Web tier:** internet-facing Application Load Balancer in two public subnets; web EC2 Auto Scaling Group across two private web subnets.
- **Application tier:** application EC2 Auto Scaling Group across two private app subnets. The ALB forwards `/api/*` to this tier.
- **Database tier:** encrypted, private, Multi-AZ Amazon RDS for MySQL in two isolated DB subnets.
- **Availability:** two Availability Zones, two NAT Gateways (one per AZ), health-checked ALB target groups, and Multi-AZ RDS.

This is a learning/demo implementation. The sample app endpoint returns a health message; it does not yet connect to RDS. Add application code, database credentials from Secrets Manager, TLS/ACM, WAF, logging, and monitoring before production use.

## Files
Requested files are included: `provider.tf`, `vpc.tf`, `igw.tf`, `subnets.tf`, `nat_gateway.tf`, `route_private.tf`, `alb_sg.tf`, `app_sg.tf`, `web_sg.tf`, `db_sg.tf`, `ec2.tf`, `auto-scaling-group.tf`, `alb.tf`, `rds.tf`, `variables.tf`, and `install-apache.sh`.
Additional support files: `versions.tf`, `outputs.tf`, `terraform.tfvars.example`.

## Prerequisites
1. AWS account and an IAM identity with permissions to create VPC, EC2, ELB, Auto Scaling, EIP, and RDS resources.
2. AWS CLI configured (`aws configure` or an attached IAM role). Do not hard-code access keys in Terraform.
3. Terraform 1.5+ installed.

## Deploy
```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and set a strong db_password.
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Open the output `alb_dns_name` in a browser. Test the application target:
```bash
curl http://$(terraform output -raw alb_dns_name)/api/health
```
The sample app returns a plain-text health response for any path.

## Destroy
```bash
terraform destroy
```

## Cost and safety notes
- This stack is **not free-tier friendly**: two NAT Gateways, an internet-facing ALB, Multi-AZ RDS, and EC2 instances incur ongoing charges. NAT Gateways in particular have hourly and data-processing costs.
- Run `terraform destroy` when finished with a lab, after confirming you do not need the data.
- The example sets `skip_final_snapshot = true` and `deletion_protection = false` to make lab cleanup straightforward. Change both for production.
- `allowed_ssh_cidr` defaults to empty, so SSH ingress is disabled. Prefer Systems Manager Session Manager over opening SSH.
- HTTP listener only is configured. Although the ALB security group permits 443, add an ACM certificate and HTTPS listener before serving real traffic.
- Keep `terraform.tfvars` out of Git. Use Secrets Manager or another secure secret workflow for production DB credentials.
