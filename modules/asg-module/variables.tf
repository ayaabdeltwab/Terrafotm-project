variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "SSH key pair name"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for ASG"
  type        = list(string)
}

variable "target_group_arn" {
  description = "Target Group ARN for attaching ASG to ALB"
  type        = string
}

variable "launch_template_name" {
  description = "Prefix name for the EC2 launch template"
  type        = string
  default     = "flask-launch"
}

variable "asg_name" {
  description = "Name of the Auto Scaling Group"
  type        = string
  default     = "flask-asg"
}

variable "instance_name_prefix" {
  description = "Name prefix tag for EC2 instances"
  type        = string
  default     = "flask-instance"
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances"
  type        = number
  default     = 1
}

variable "min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 2
}

variable "common_tags" {
  description = "Map of common tags to apply to resources"
  type = map(string)
  default = {
    Project     = "flask-notes"
    Environment = "dev"
    Owner       = "Aya"
  }
}

variable "user_data_base64" {
  description = "Base64-encoded user data for EC2 instances"
  type        = string
  default     = ""
}