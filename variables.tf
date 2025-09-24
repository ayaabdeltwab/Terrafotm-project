variable "ami_id" {
  description = "AMI ID to use for EC2 and ASG instances"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 us-east-1
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Project     = "flask-notes"
    Environment = "dev"
    Owner       = "Aya"
    Department  = "DevOps"
  }
}
