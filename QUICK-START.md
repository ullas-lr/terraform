# ⚡ 5-Minute Quick Start Guide

## Prerequisites Check ✅

```bash
# 1. Check Terraform is installed
terraform version
# Should show: Terraform v1.x.x

# 2. Check AWS credentials
aws sts get-caller-identity
# Should show your AWS account info
```

If either fails, see **Prerequisites** section in README.md

## Step-by-Step Commands

### 1️⃣ Initialize (30 seconds)
```bash
cd /Users/lakkurra/msrit/terraform-demo
terraform init
```
**What happens:** Downloads AWS provider plugin

### 2️⃣ Preview (1 minute)
```bash
terraform plan
```
**What happens:** Shows what will be created
**Look for:** `Plan: X to add, 0 to change, 0 to destroy`

### 3️⃣ Deploy (2-3 minutes)
```bash
terraform apply
```
- Review the plan
- Type: `yes`
- Wait for completion

**What happens:** Creates all AWS resources

### 4️⃣ Test (30 seconds)
```bash
# Get the URL from output
terraform output ec2_instance_urls

# Open in browser or:
curl http://YOUR_INSTANCE_IP
```

### 5️⃣ Cleanup (1-2 minutes)
```bash
terraform destroy
```
- Type: `yes`
- Wait for completion

**⚠️ IMPORTANT:** Always destroy when done!

## That's It! 🎉

**Total Time:** 5-7 minutes from zero to deployed web server!

## What Got Created?

Run this to see everything:
```bash
terraform output deployment_summary
```

## Troubleshooting

**Problem:** `Error: No valid credential sources`
**Fix:** Run `aws configure` and enter your credentials

**Problem:** Can't access the web server
**Fix:** Wait 2-3 minutes for instance to fully boot

**Problem:** `Error: ... already exists`
**Fix:** Run `terraform apply` again (random suffix will change)

## Next Steps

1. Open `s3.tf` - simplest file to understand
2. Open `ec2.tf` - see how servers are created
3. Edit `terraform.tfvars` - change the project name
4. Run `terraform apply` again to see changes

**Happy Learning! 🚀**

