#!/bin/bash

# Validate service script for CodeDeploy
echo "Validating web service..."

# Wait a moment for the service to fully start
sleep 10

# Check if Apache is running
if ! systemctl is-active --quiet httpd; then
    echo "ERROR: Apache web server is not running"
    exit 1
fi

# Test HTTP response
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/)

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "SUCCESS: Web service is responding correctly (HTTP $HTTP_CODE)"
    echo "Service validation completed successfully"
else
    echo "ERROR: Web service is not responding correctly (HTTP $HTTP_CODE)"
    exit 1
fi