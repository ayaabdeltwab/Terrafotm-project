output "private_key_pem" {
  value       = module.ec2.private_key_pem
  sensitive   = true
}

output "bastion_public_ip" {
  value = module.ec2.bastion_public_ip
}

output "generated_key_name" {
  value = module.ec2.generated_key_name
}

output "public_instance_ids" {
  value = module.ec2.public_instance_ids
}

output "private_instance_ids" {
  value = module.ec2.private_instance_ids
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "nat_gateway_id" {
  value = module.vpc.nat_gateway_id
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "target_group_arn" {
  value = module.alb.target_group_arn
}

output "asg_name" {
  value = module.asg.asg_name
}
