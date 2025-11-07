output "k3s_server_public_ip" {
  value       = aws_instance.k3s_server.public_ip
  description = "Public IP of the k3s server"
}

output "k3s_server_private_ip" {
  value       = aws_instance.k3s_server.private_ip
  description = "Private IP of the k3s server"
}

output "k3s_agents_public_ips" {
  value       = [for i in aws_instance.k3s_agent : i.public_ip]
  description = "Public IPs of k3s agents"
}

output "k3s_agents_private_ips" {
  value       = [for i in aws_instance.k3s_agent : i.private_ip]
  description = "Private IPs of k3s agents"
}