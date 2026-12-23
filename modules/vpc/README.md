# VPC Module

Creates an AWS VPC across 2 AZs, with a public and private /24 subnet in each, 
an Internet Gateway and separate route tables. 

No NAT Gateways yet, so private subnets have no internet access.

## Inputs

| Name | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `name` | `string` | n/a | Name prefix for all VPC resources |
| `vpc_cidr` | `string` | `"10.0.0.0/16"` | IPv4 `/16` CIDR block for the VPC |
| `tags` | `map(string)` | `{}` | Common tags applied to all resources |

## Outputs

* `vpc_id` - VPC ID
* `vpc_cidr_block` - VPC CIDR block
* `availability_zones` - The 2 AZs selected dynamically
* `public_subnet_ids` / `private_subnet_ids` - Lists of subnet IDs
* `public_subnet_ids_by_key` - Map of `"a"`/`"b"` to public subnet IDs

## Usage

```hcl
module "vpc" {
  source = "../modules/vpc"
  name   = "myapp"
}
```
