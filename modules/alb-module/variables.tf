variable "vpc_id" {
  description = "VPC ID for the ALB"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "alb_name" {
  description = "Name of the Load Balancer"
  type        = string
  default     = "app-alb"
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default = {
    Project     = "flask-notes"
    Environment = "dev"
    Owner       = "Aya"
    Terraform   = "true"
  }
}
