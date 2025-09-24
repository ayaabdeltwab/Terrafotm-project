# Terraform AWS Infrastructure Project

## 📌 Overview
This project provisions AWS infrastructure using **Terraform**.  
It is structured with reusable **modules** to make the setup more organized and scalable.  

The configuration includes:
- VPC and networking setup
- Auto Scaling Groups (ASG)
- Load Balancer
- EC2 instances
- Security groups
- Outputs and variables for flexibility

---

## 📂 Project Structure
Terraform-project/
│── main.tf # Root configuration calling the modules
│── variables.tf # Input variables
│── outputs.tf # Outputs for resources
│── .gitignore # Ignoring Terraform state and cache files
│── modules/ # Reusable Terraform modules
│ └── asg-module/ # Example: Auto Scaling Group module
