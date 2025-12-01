output "ansible_master_public_ip" {
  description = "Public IP of Ansible Master Node"
  value       = aws_instance.control.public_ip
}

output "worker1_public_ip" {
  description = "Public IP of Worker Node 1"
  value       = aws_instance.worker1.public_ip
}

output "worker2_public_ip" {
  description = "Public IP of Worker Node 2"
  value       = aws_instance.worker2.public_ip
}

output "all_private_ips" {
  description = "Private IPs of all servers"
  value = [
    aws_instance.control.private_ip,
    aws_instance.worker1.private_ip,
    aws_instance.worker2.private_ip
  ]
}
