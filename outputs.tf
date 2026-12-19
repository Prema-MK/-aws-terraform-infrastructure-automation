output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "security_group_id" {
  description = "Web security group ID"
  value       = module.networking.security_group_id
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "public_ip" {
  description = "EC2 Elastic IP address"
  value       = module.compute.public_ip
}

output "instance_public_dns" {
  description = "EC2 public DNS"
  value       = module.compute.instance_public_dns
}