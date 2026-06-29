#!/bin/bash

# Setup script for the AIOps Claude Skills repository
echo "🚀 Starting AIOps environment setup..."

# Check dependencies
echo "Checking dependencies..."
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform not found. Please install Terraform >= 1.5.0"
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Required for some skills."
    exit 1
fi

if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found. Required for some skills."
    exit 1
fi

# Set execution permissions
echo "Setting execution permissions for skills..."
chmod +x ../skills/provision-database/index.js
chmod +x ../skills/remediate-incident/remediate.py

# Initialize Terraform modules (mock)
echo "Initializing local Terraform modules..."
cd ../terraform/database && terraform init -backend=false
cd ../../terraform/kubernetes && terraform init -backend=false

echo "✅ Environment setup completed successfully!"
echo "To get started, try running the database provisioning skill:"
echo "$ ../skills/provision-database/index.js ../examples/DATABASE.spec.md"
