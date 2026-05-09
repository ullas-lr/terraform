##########################################
# EC2.TF
# Virtual Machines (Servers) on AWS
# FREE TIER: 750 hours/month of t2.micro (about 1 instance)
##########################################

##########################################
# SECURITY GROUP (Firewall Rules)
##########################################

resource "aws_security_group" "web_sg" {
  name        = "${var.project_name}-web-sg"
  description = "Allow SSH and HTTP traffic"

  # Incoming rule: Allow SSH (port 22)
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_ssh_cidr
  }

  # Incoming rule: Allow HTTP (port 80)
  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Allow from anywhere
  }

  # Outgoing rule: Allow everything
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}

##########################################
# FIND THE LATEST AMAZON LINUX 2 AMI
# (AMI = Amazon Machine Image = Operating System)
##########################################

data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

##########################################
# CREATE EC2 INSTANCES
##########################################

resource "aws_instance" "web_server" {
  count = var.ec2_instance_count  # How many servers to create

  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type  # t2.micro = FREE
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name

  # Script that runs when instance starts
  user_data = <<-EOF
              #!/bin/bash
              # Update the system
              dnf update -y

              # Install Apache web server
              dnf install -y httpd

              # Start Apache
              systemctl start httpd
              systemctl enable httpd

              # Create a simple webpage
              cat > /var/www/html/index.html <<HTML
              <!DOCTYPE html>
              <html>
              <head>
                  <title>Server ${count.index + 1}</title>
                  <style>
                      body {
                          font-family: Arial, sans-serif;
                          max-width: 800px;
                          margin: 50px auto;
                          padding: 20px;
                          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                          color: white;
                          text-align: center;
                      }
                      .box {
                          background: rgba(255,255,255,0.1);
                          padding: 30px;
                          border-radius: 10px;
                          backdrop-filter: blur(10px);
                      }
                      h1 { font-size: 3em; margin: 0; }
                      .info { 
                          background: rgba(0,0,0,0.2);
                          padding: 15px;
                          border-radius: 5px;
                          margin: 20px 0;
                      }
                  </style>
              </head>
              <body>
                  <div class="box">
                      <h1>🚀 Server #${count.index + 1}</h1>
                      <p style="font-size: 1.5em;">Created with Terraform!</p>
                      <div class="info">
                          <p><strong>Hostname:</strong> $(hostname)</p>
                          <p><strong>Instance Type:</strong> ${var.instance_type}</p>
                      </div>
                      <p>✅ This is running on AWS Free Tier</p>
                      <p>🎓 Learn Terraform • Build Infrastructure as Code</p>
                  </div>
              </body>
              </html>
              HTML
              EOF

  # Storage configuration
  root_block_device {
    volume_size           = var.root_volume_size  # GB
    volume_type           = "gp2"                  # General Purpose SSD
    delete_on_termination = true                   # Delete when instance is destroyed

    tags = {
      Name = "${var.project_name}-volume-${count.index + 1}"
    }
  }

  tags = {
    Name   = "${var.project_name}-server-${count.index + 1}"
    Number = count.index + 1
  }
}

##########################################
# ELASTIC IPs (Optional, disabled by default)
# FREE: Only while attached to running instance
# COST: $0.005/hour if NOT attached!
##########################################

resource "aws_eip" "server_eip" {
  count    = var.create_elastic_ips ? var.ec2_instance_count : 0
  instance = aws_instance.web_server[count.index].id
  domain   = "vpc"

  tags = {
    Name = "${var.project_name}-eip-${count.index + 1}"
  }

  depends_on = [aws_instance.web_server]
}

##########################################
# What did we create?
# - Security group (firewall allowing SSH and HTTP)
# - EC2 instance(s) with Apache web server
# - Beautiful web page showing it works!
# - (Optional) Elastic IP for static IP address
##########################################

