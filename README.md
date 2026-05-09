# 🚀 Terraform Demo - AWS Free Tier Safe

A beginner-friendly Terraform project that creates AWS resources safely within the **FREE TIER** limits.

## 📦 What Will Be Created?

| Resource | Quantity | Free Tier Limit | Safe? |
|----------|----------|-----------------|-------|
| **S3 Bucket** | 1 | 5GB storage, 20K GET, 2K PUT/month | ✅ Yes |
| **IAM User** | 1 | Unlimited | ✅ Yes |
| **IAM Role** | 1 | Unlimited | ✅ Yes |
| **EC2 Instance** | 1 (configurable) | 750 hours/month of t2.micro | ✅ Yes |
| **Security Group** | 1 | Unlimited | ✅ Yes |

## 📁 File Structure (Easy to Understand!)

```
terraform-demo/
├── providers.tf      ← Configures AWS connection
├── variables.tf      ← All configurable values
├── s3.tf            ← Creates S3 bucket
├── iam.tf           ← Creates IAM users & roles
├── ec2.tf           ← Creates EC2 instances & security groups
├── outputs.tf       ← Shows results after deployment
├── terraform.tfvars ← Your custom values
└── README.md        ← This file!
```

**Why split into multiple files?**
- Easier to read and understand
- Each file has ONE responsibility
- Makes learning Terraform simpler!
- This is how real projects are organized

## 🔧 Prerequisites

### 1. Install Terraform
```bash
# Check if already installed
terraform version

# macOS (using Homebrew)
brew install terraform

# Or download from: https://www.terraform.io/downloads
```

### 2. Configure AWS Credentials

**Option A: Using AWS CLI (Recommended)**
```bash
# Install AWS CLI
brew install awscli

# Configure credentials
aws configure
# Enter: Access Key ID
# Enter: Secret Access Key
# Enter: Region (e.g., us-east-1)
# Enter: Output format (json)
```

**Option B: Environment Variables**
```bash
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

**Get AWS Credentials:**
1. Login to AWS Console
2. Go to: IAM → Users → Your User → Security Credentials
3. Create Access Key
4. Save both Access Key ID and Secret Access Key

## 🚀 Quick Start (5 Minutes!)

### Step 1: Initialize Terraform
```bash
cd /Users/lakkurra/msrit/terraform-demo

# Download AWS provider
terraform init
```

**What this does:** Downloads the AWS plugin so Terraform can talk to AWS.

### Step 2: Preview Changes
```bash
# See what will be created (doesn't create anything yet!)
terraform plan
```

**What this does:** Shows a preview of all resources that will be created. **Always run this first!**

### Step 3: Create Resources
```bash
# Create everything!
terraform apply

# Review the plan, then type: yes
```

**What this does:** Actually creates all the AWS resources.

### Step 4: Access Your Web Server
After apply completes, you'll see output like:
```
ec2_instance_urls = [
  "http://54.123.45.67"
]
```

Open that URL in your browser to see your web server! 🎉

### Step 5: Clean Up (IMPORTANT!)
```bash
# Destroy everything to avoid charges
terraform destroy

# Type: yes
```

**⚠️ ALWAYS destroy resources when done!**

## 🎓 For Students: Learning Each File

### 1️⃣ Start with `providers.tf`
- Understand how to configure AWS
- See how providers work
- Learn about default tags

### 2️⃣ Read `variables.tf`
- See all configurable values
- Understand variable types
- Learn about validation rules

### 3️⃣ Study `s3.tf` (Simplest!)
- Create an S3 bucket
- Enable versioning
- Block public access
- **Try:** Change the bucket name

### 4️⃣ Explore `iam.tf`
- Create IAM users
- Create IAM roles
- Attach permissions
- **Try:** Change the user name

### 5️⃣ Dive into `ec2.tf`
- Create security groups (firewalls)
- Launch EC2 instances
- Install web server automatically
- **Try:** Change the web page content

### 6️⃣ Check `outputs.tf`
- Display important information
- Format output nicely
- **Try:** Add a new output

## 🧪 Experiments to Try

### Experiment 1: Change the Project Name
```bash
# Edit terraform.tfvars
project_name = "my-awesome-project"

# Apply changes
terraform apply
```

### Experiment 2: Change the Web Page
1. Edit `ec2.tf`
2. Find the HTML section in `user_data`
3. Change the title or content
4. Run: `terraform apply`
5. Note: You'll need to recreate the instance to see changes

### Experiment 3: Add More Instances (Careful!)
```bash
# Edit terraform.tfvars
ec2_instance_count = 2  # ⚠️ May exceed free tier with 2 running 24/7!

terraform apply
```

### Experiment 4: Use a Different Region
```bash
# Edit terraform.tfvars
aws_region = "us-west-2"

# Need to destroy and recreate
terraform destroy
terraform apply
```

## 🔍 Understanding Terraform Commands

### Essential Commands
```bash
# Initialize project (run first!)
terraform init

# Format code nicely
terraform fmt

# Check syntax
terraform validate

# Preview changes
terraform plan

# Create/update resources
terraform apply

# Destroy everything
terraform destroy

# Show current state
terraform show

# List all resources
terraform state list

# Show specific output
terraform output ec2_instance_urls
```

### Helpful Commands
```bash
# See all outputs
terraform output

# See sensitive outputs
terraform output iam_secret_access_key

# Refresh state (sync with AWS)
terraform refresh

# See dependency graph
terraform graph | dot -Tpng > graph.png
```

## 💰 Cost Safety Features

### Built-in Protections
1. **Instance Type Validation**: Only allows `t2.micro`
2. **Instance Count Validation**: Warns if > 2
3. **Volume Size Validation**: Keeps within 30GB
4. **Default to Safe Values**: All defaults are free tier safe
5. **Clear Warnings**: Comments highlight cost risks

### Monitor Your Usage
```bash
# Check AWS Billing Dashboard regularly
# https://console.aws.amazon.com/billing/

# Set up AWS Budget Alert:
# Billing Dashboard → Budgets → Create Budget
# Set alert at $1 to catch any charges early
```

## 🚨 Common Issues & Solutions

### Issue 1: "Error: No valid credential sources found"
**Solution:** AWS credentials not configured
```bash
aws configure
# Or set environment variables
```

### Issue 2: "Error: creating EC2 Instance: UnauthorizedOperation"
**Solution:** Your AWS user needs permissions
- Attach `AmazonEC2FullAccess` policy to your IAM user

### Issue 3: "Error: creating S3 bucket: BucketAlreadyExists"
**Solution:** S3 bucket names must be globally unique
- Change `project_name` in `terraform.tfvars`
- Or just run `terraform apply` again (random suffix will change)

### Issue 4: "Error: Provider produced inconsistent result"
**Solution:** Usually temporary, try again
```bash
terraform destroy
rm -rf .terraform/
terraform init
terraform apply
```

### Issue 5: Can't access web server at HTTP URL
**Solution:** Wait 2-3 minutes after apply
- Instance needs time to boot and install Apache
- Check security group allows your IP
- Try: `curl http://<ip>`

## 📚 Learning Resources

### Official Terraform
- 📖 [Terraform Documentation](https://www.terraform.io/docs)
- 🎓 [HashiCorp Learn](https://learn.hashicorp.com/terraform)
- 📦 [Terraform Registry](https://registry.terraform.io/)

### AWS Free Tier
- 💰 [AWS Free Tier Details](https://aws.amazon.com/free/)
- 📊 [AWS Billing Dashboard](https://console.aws.amazon.com/billing/)

### Community
- 💬 [Terraform Community Forum](https://discuss.hashicorp.com/)
- 🐙 [Terraform GitHub](https://github.com/hashicorp/terraform)

## 🎯 Next Steps

### Beginner Level
1. ✅ Deploy this project successfully
2. ✅ Understand each file
3. ✅ Make small changes
4. ✅ Destroy and recreate multiple times

### Intermediate Level
1. Add more variables
2. Create multiple environments (dev/staging/prod)
3. Use Terraform modules
4. Set up remote state (S3 + DynamoDB)

### Advanced Level
1. Implement CI/CD with Terraform
2. Use Terraform workspaces
3. Create custom modules
4. Multi-cloud deployment

## ⚠️ Important Reminders

### DO ✅
- Run `terraform plan` before `apply`
- Destroy resources when not using them
- Check AWS Billing Dashboard weekly
- Keep within 1 t2.micro instance
- Use version control (git)

### DON'T ❌
- Don't commit `terraform.tfstate` to git (add to .gitignore)
- Don't share your AWS credentials
- Don't run multiple large instances
- Don't leave resources running overnight (when learning)
- Don't skip the `plan` step

## 🆘 Getting Help

### In Class
1. Check this README first
2. Run `terraform validate` to check syntax
3. Read the error message carefully
4. Ask your instructor

### After Class
1. Check [Terraform Documentation](https://www.terraform.io/docs)
2. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/terraform)
3. Ask in [HashiCorp Forum](https://discuss.hashicorp.com/)

## 📝 Assignment Ideas

### Assignment 1: Modify the Web Server
- Change the HTML to show your name
- Add more information to the page
- Change the colors

### Assignment 2: Add Outputs
- Add output for S3 bucket region
- Add output for EC2 instance type
- Add output for security group name

### Assignment 3: Variables
- Add a new variable for `owner_name`
- Use it in tags
- Use it in the web page content

### Assignment 4: Documentation
- Document what each resource does
- Explain the purpose of each variable
- Create a diagram of the infrastructure

## 🏆 Certification Path

After mastering this:
1. **Practice** more Terraform projects
2. **Study** for HashiCorp Terraform Associate
3. **Take** the certification exam ($70)
4. **Add** to your resume!

---

## 📞 Questions?

- **Instructor Email:** [your-email]
- **Course Repo:** [your-github-repo]
- **Office Hours:** [your-schedule]

---

**Good luck with your Terraform journey! 🚀**

Remember: Infrastructure as Code is the future. You're learning a valuable skill!

---

**Last Updated:** December 2024
**Terraform Version:** >= 1.0
**AWS Provider Version:** ~> 5.0

