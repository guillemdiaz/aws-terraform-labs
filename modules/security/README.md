# Security Group Module

Creates an AWS security group with configurable ingress and egress rules, 
each managed as a separate resource.

## Inputs

| Name | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `name` | `string` | n/a | Base name of the security group (`-sg` is added) |
| `description` | `string` | `"Managed by Terraform"` | Description of the security group |
| `vpc_id` | `string` | n/a | ID of the VPC where the security group will be created |
| `ingress_rules` | `map(object)` | `{}` | Map of inbound security group rules |
| `egress_rules` | `map(object)` | `{}` | Map of outbound security group rules |
| `tags` | `map(string)` | `{}` | Common tags applied to all resources |

Each rule needs `description` and `ip_protocol`, plus either `cidr_ipv4` or
`referenced_security_group_id`. `from_port` and `to_port` are optional in the 
type, but needed for TCP and UDP rules.

## Outputs

* `security_group_id` - Security group ID
* `security_group_arn` - Security group ARN

## Usage

```hcl
module "security" {
  source = "../modules/security"

  name   = "myapp"
  vpc_id = "vpc-0abc123"

  egress_rules = {
    https = {
      description = "HTTPS to anywhere"
      ip_protocol = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
}
```
