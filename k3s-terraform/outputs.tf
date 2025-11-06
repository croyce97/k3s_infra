output "instance_ids" {
  description = "IDs of EC2 instances."
  value       = aws_instance.nodes[*].id
}

output "public_ips" {
  description = "Public IPs of EC2 instances."
  value       = aws_instance.nodes[*].public_ip
}

output "private_ips" {
  description = "Private IPs of EC2 instances."
  value       = aws_instance.nodes[*].private_ip
}

output "security_group_id" {
  description = "Security group ID used by nodes."
  value       = aws_security_group.nodes.id
}