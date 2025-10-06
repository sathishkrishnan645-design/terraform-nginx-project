#!/bin/bash
set -xe

# Update system
yum update -y

# Install SSM Agent (Amazon Linux 2 already has it, but this ensures it's latest)
yum install -y amazon-ssm-agent
systemctl enable amazon-ssm-agent
systemctl start amazon-ssm-agent

# Enable Amazon Linux Extras repo and install Nginx
amazon-linux-extras enable nginx1
yum install -y nginx

# Create web root if missing
mkdir -p /usr/share/nginx/html

# Pull static site content from S3
aws s3 cp s3://${bucket_name}/index.html /usr/share/nginx/html/index.html
aws s3 cp s3://${bucket_name}/counter.js /usr/share/nginx/html/counter.js

# Fix permissions
chown nginx:nginx /usr/share/nginx/html/*

# Enable and start Nginx
systemctl enable nginx
systemctl start nginx

