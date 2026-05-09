##########################################
# OUTPUTS.TF
# Show important information after deployment
##########################################

##########################################
# S3 Outputs
##########################################

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.demo_bucket.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.demo_bucket.arn
}

##########################################
# IAM Outputs
##########################################

output "iam_user_name" {
  description = "Name of the IAM user"
  value       = aws_iam_user.demo_user.name
}

output "iam_user_arn" {
  description = "ARN of the IAM user"
  value       = aws_iam_user.demo_user.arn
}

output "iam_role_name" {
  description = "Name of the IAM role for EC2"
  value       = aws_iam_role.ec2_role.name
}

output "iam_access_key_id" {
  description = "Access Key ID (if created)"
  value       = var.create_iam_access_key ? aws_iam_access_key.demo_user_key[0].id : "Not created (set create_iam_access_key=true)"
}

output "iam_secret_access_key" {
  description = "Secret Access Key (if created) - SENSITIVE!"
  value       = var.create_iam_access_key ? aws_iam_access_key.demo_user_key[0].secret : "Not created"
  sensitive   = true  # This hides the value from normal output
}

##########################################
# EC2 Outputs
##########################################

output "ec2_instance_ids" {
  description = "IDs of EC2 instances"
  value       = aws_instance.web_server[*].id
}

output "ec2_public_ips" {
  description = "Public IP addresses of EC2 instances"
  value       = aws_instance.web_server[*].public_ip
}

output "ec2_instance_urls" {
  description = "URLs to access the web servers"
  value = [
    for instance in aws_instance.web_server :
    "http://${instance.public_ip}"
  ]
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.web_sg.id
}

##########################################
# Summary Output (Easy to read!)
##########################################

output "deployment_summary" {
  description = "Summary of what was created"
  value = <<-EOT
  
  ╔═══════════════════════════════════════════════════════════╗
  ║           🎉 TERRAFORM DEPLOYMENT SUCCESSFUL! 🎉          ║
  ╚═══════════════════════════════════════════════════════════╝
  
  📦 S3 BUCKET
     Name: ${aws_s3_bucket.demo_bucket.id}
     Versioning: Enabled
  
  👤 IAM USER
     Name: ${aws_iam_user.demo_user.name}
     Permissions: Read-Only Access
  
  🔑 IAM ROLE
     Name: ${aws_iam_role.ec2_role.name}
     Purpose: EC2 instances can access S3
  
  🖥️  EC2 INSTANCES
     Count: ${var.ec2_instance_count}
     Type: ${var.instance_type}
     Status: Running with Apache web server
  
  🌐 ACCESS YOUR SERVERS
     ${join("\n     ", [for instance in aws_instance.web_server : "→ http://${instance.public_ip}"])}
  
  ⚠️  REMEMBER TO DESTROY
     When done: terraform destroy
     (to avoid any unexpected charges!)
  
  ╚═══════════════════════════════════════════════════════════╝
  EOT
}

##########################################
# Cost Warning
##########################################

output "free_tier_reminder" {
  description = "Free tier reminder"
  value = <<-EOT
  
  💰 FREE TIER STATUS:
  
  ✅ Safe Resources (Always Free):
     • IAM Users & Roles (No charge)
     • Security Groups (No charge)
  
  ⚠️  Free Tier Limited (Monitor usage):
     • S3: 5GB storage, 20K GET, 2K PUT/month
     • EC2 t2.micro: 750 hours/month (≈1 instance 24/7)
     • EBS: 30GB storage/month
  
  🚨 BE CAREFUL:
     • Run only 1 t2.micro instance to stay free
     • Destroy resources when not in use
     • Check AWS Billing Dashboard regularly
  
  🔨 To clean up: terraform destroy
  
  EOT
}

