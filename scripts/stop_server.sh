#!/bin/bash

# Stop server script for CodeDeploy
echo "Stopping Apache web server..."

# Check if Apache is running and stop it
if systemctl is-active --quiet httpd; then
    systemctl stop httpd
    echo "Apache web server stopped"
else
    echo "Apache web server is not running"
fi

echo "Server stop completed"