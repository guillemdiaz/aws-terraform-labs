output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "availability_zones" {
  description = "List of Availability Zones used by the VPC."
  value       = local.azs
}

output "public_subnet_ids" {
  description = "Ordered list of public subnet IDs."
  value       = [for k in sort(keys(aws_subnet.public)) : aws_subnet.public[k].id]
}

output "private_subnet_ids" {
  description = "Ordered list of private subnet IDs."
  value       = [for k in sort(keys(aws_subnet.private)) : aws_subnet.private[k].id]
}

output "public_subnet_ids_by_key" {
  description = "Map of public subnet keys (a, b) to subnet IDs."
  value       = { for k, s in aws_subnet.public : k => s.id }
}