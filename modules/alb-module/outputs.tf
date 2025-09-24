output "alb_dns_name" {
  description = "Public DNS name of the ALB"
  value       = aws_lb.app_alb.dns_name
}

output "target_group_arn" {
  description = "Target Group ARN for registering EC2 or ASG"
  value       = aws_lb_target_group.alb_tg.arn
}
