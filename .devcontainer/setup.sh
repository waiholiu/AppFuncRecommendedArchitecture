#!/bin/bash

echo "Setting up Azure Functions development environment..."

# Install Azure Functions Core Tools
echo "Installing Azure Functions Core Tools..."
curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg
sudo mv microsoft.gpg /etc/apt/trusted.gpg.d/microsoft.gpg

sudo sh -c 'echo "deb [arch=amd64] https://packages.microsoft.com/repos/microsoft-ubuntu-$(lsb_release -cs)-prod $(lsb_release -cs) main" > /etc/apt/sources.list.d/dotnetdev.list'

sudo apt-get update
sudo apt-get install -y azure-functions-core-tools-4

# Verify installation
echo "Verifying installations..."
func --version
az --version
dotnet --version

# Navigate to app directory and restore packages
cd /workspaces/AppFuncRecommendedArchitecture/app
echo "Restoring .NET packages..."
dotnet restore

echo "Setup complete! You can now use F5 to debug Azure Functions locally."
echo "The function app will be available at http://localhost:7071"