#!/bin/bash

# Install dependencies script for CodeDeploy
echo "Installing dependencies..."

# Update system packages
yum update -y

# Install Apache if not already installed
if ! command -v httpd &> /dev/null; then
    yum install -y httpd
fi

# Ensure Apache is enabled
systemctl enable httpd

echo "Dependencies installation completed"