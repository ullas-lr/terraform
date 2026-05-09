##########################################
# S3.TF
# Create an S3 bucket for storage
# FREE TIER: 5GB storage, 20K GET, 2K PUT requests/month
##########################################

# Generate a random suffix so bucket name is globally unique
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# Create the S3 bucket
resource "aws_s3_bucket" "demo_bucket" {
  bucket = "${var.project_name}-bucket-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "${var.project_name}-demo-bucket"
    Description = "Demo S3 bucket for learning Terraform"
  }
}

# Enable versioning (keeps history of file changes)
resource "aws_s3_bucket_versioning" "demo_versioning" {
  bucket = aws_s3_bucket.demo_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Block all public access (security best practice!)
resource "aws_s3_bucket_public_access_block" "demo_public_block" {
  bucket = aws_s3_bucket.demo_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

##########################################
# What did we create?
# - 1 S3 bucket with a unique name
# - Versioning enabled (track changes)
# - Public access blocked (secure by default)
##########################################

