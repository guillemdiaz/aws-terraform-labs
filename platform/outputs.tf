output "vpc_id" {
  description = "ID of the platform VPC."
  value       = module.vpc.vpc_id
}

output "availability_zones" {
  description = "Availability Zones used by the platform VPC."
  value       = module.vpc.availability_zones
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.vpc.private_subnet_ids
}

output "ec2_security_group_id" {
  description = "ID of the test EC2 security group."
  value       = module.ec2_security.security_group_id
}

output "ec2_public_ip" {
  description = "Public IPv4 address of the test EC2 instance."
  value       = aws_instance.connectivity_test.public_ip
}