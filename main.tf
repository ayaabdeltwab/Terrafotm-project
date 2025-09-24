provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source               = "./modules/vpc-module"

  vpc_cidr             = "10.0.0.0/16"
  vpc_name             = "erraform-vpc"
  azs                  = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.101.0/24", "10.0.102.0/24"]

  environment          = "dev"
  project              = "flask-notes"
  common_tags = {
    Owner      = "Aya"
    Department = "DevOps"
  }
}
module "ec2" {
  source             = "./modules/ec2-module"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
}

module "alb" {
  source             = "./modules/alb-module"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
}

module "asg" {
  source                = "./modules/asg-module"
  ami_id                = var.ami_id
  instance_type         = "t2.micro"
  key_pair_name         = module.ec2.generated_key_name         
  security_group_id     = module.ec2.bastion_sg_id              
  subnet_ids            = module.vpc.public_subnet_ids
  target_group_arn      = module.alb.target_group_arn
  user_data_base64      = ""                                    
  common_tags           = var.common_tags
}

