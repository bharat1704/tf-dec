output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "Ordered list of public subnet IDs."
  value       = [for idx in range(var.az_count) : aws_subnet.public[idx].id]
}

output "private_subnet_ids" {
  description = "Ordered list of private application subnet IDs."
  value       = [for idx in range(var.az_count) : aws_subnet.private[idx].id]
}

output "database_subnet_ids" {
  description = "Ordered list of isolated database subnet IDs."
  value       = [for idx in range(var.az_count) : aws_subnet.database[idx].id]
}
