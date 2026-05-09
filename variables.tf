##########################################
# VARIABLES.TF
# All configurable values in one place
##########################################

variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"  # Free tier available in all regions
}

variable "environment" {
  description = "Environment name (dev/staging/prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "terraform-demo"
}

##########################################
# EC2 Variables
##########################################

variable "ec2_instance_count" {
  description = "Number of EC2 instances to create (FREE TIER: Keep it 1!)"
  type        = number
  default     = 1  # ⚠️ IMPORTANT: More than 1 may incur charges!
  
  validation {
    condition     = var.ec2_instance_count >= 0 && var.ec2_instance_count <= 2
    error_message = "⚠️ WARNING: Keep instance count between 0-2 for free tier safety!"
  }
}

variable "instance_type" {
  description = "EC2 instance type (FREE TIER: only t2.micro is free!)"
  type        = string
  default     = "t2.micro"  # ⚠️ DO NOT CHANGE - only this is free!
  
  validation {
    condition     = var.instance_type == "t2.micro"
    error_message = "⚠️ DANGER: Only t2.micro is FREE TIER eligible! Use t2.micro to avoid charges."
  }
}

variable "root_volume_size" {
  description = "Root volume size in GB (FREE TIER: up to 30GB)"
  type        = number
  default     = 8  # Small size, plenty for demo
  
  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 30
    error_message = "Volume size must be between 8-30 GB for free tier."
  }
}

variable "allowed_ssh_cidr" {
  description = "CIDR blocks allowed to SSH (for security, use your IP)"
  type        = list(string)
  default     = ["0.0.0.0/0"]  # ⚠️ WARNING: This allows SSH from anywhere! Change in production!
}

variable "key_name" {
  description = "EC2 key pair name for SSH access (create one in AWS Console under EC2 > Key Pairs first)"
  type        = string
  default     = null  # null = no key pair; SSH won't work until this is set
}

##########################################
# IAM Variables
##########################################

variable "create_iam_access_key" {
  description = "Create IAM access key for demo user? (stores in state file - be careful!)"
  type        = bool
  default     = false  # Safer to not create by default
}

##########################################
# Optional Features
##########################################

variable "create_elastic_ips" {
  description = "Create Elastic IPs? (FREE if attached, costs money if not!)"
  type        = bool
  default     = false  # Safer to disable by default
}

