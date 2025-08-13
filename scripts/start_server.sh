#!/bin/bash

# Start server script for CodeDeploy
echo "Starting Apache web server..."

# Start Apache service
systemctl start httpd

# Check if Apache started successfully
if systemctl is-active --quiet httpd; then
    echo "Apache web server started successfully"
else
    echo "Failed to start Apache web server"
    exit 1
fi

# Set proper permissions for web files
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

echo "Server start completed"