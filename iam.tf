##########################################
# IAM.TF
# Identity and Access Management (Users, Roles, Permissions)
# FREE: No charge for IAM
##########################################

##########################################
# IAM USER
# A person or application that needs AWS access
##########################################

resource "aws_iam_user" "demo_user" {
  name = "${var.project_name}-user"

  tags = {
    Name        = "${var.project_name}-demo-user"
    Description = "Demo IAM user for learning"
  }
}

# Create access key for the user (optional, disabled by default)
resource "aws_iam_access_key" "demo_user_key" {
  count = var.create_iam_access_key ? 1 : 0
  user  = aws_iam_user.demo_user.name
}

# Give the user read-only permissions (safe for learning)
resource "aws_iam_user_policy_attachment" "demo_user_readonly" {
  user       = aws_iam_user.demo_user.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

##########################################
# IAM ROLE
# Permissions that EC2 instances can assume
##########################################

resource "aws_iam_role" "ec2_role" {
  name = "${var.project_name}-ec2-role"

  # This policy allows EC2 to use this role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-ec2-role"
    Description = "Role for EC2 instances to access AWS services"
  }
}

# Give the role permission to read from S3
resource "aws_iam_role_policy_attachment" "ec2_s3_readonly" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

# Create instance profile (EC2 needs this to use the role)
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.project_name}-ec2-profile"
  role = aws_iam_role.ec2_role.name
}

##########################################
# What did we create?
# - 1 IAM User (person/app identity)
# - 1 IAM Role (for EC2 instances)
# - Permissions attached to both
# - Instance profile (glue between EC2 and role)
##########################################

