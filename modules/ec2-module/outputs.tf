output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "private_key_pem" {
  description = "Private key PEM for SSH access"
  value       = tls_private_key.bastion_key.private_key_pem
  sensitive   = true
}

output "public_instance_ids" {
  description = "List of public EC2 instance IDs"
  value       = aws_instance.public[*].id
}

output "private_instance_ids" {
  description = "List of private EC2 instance IDs"
  value       = aws_instance.private[*].id
}
output "generated_key_name" {
  value = aws_key_pair.generated.key_name
}

output "bastion_sg_id" {
  value = aws_security_group.bastion_sg.id
}

