# Platform

The main example, based on [VPC with servers in private subnets and NAT](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-example-private-subnets-nat.html) (work in progress).

Remote state key: `platform/terraform.tfstate`. First time: copy `terraform.tfvars.example` to `terraform.tfvars` and set your IP.

```bash
terraform init     
terraform plan 
terraform apply
terraform destroy
```
