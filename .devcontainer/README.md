# Azure Functions Development with Codespaces

This repository includes a complete dev container configuration for Azure Functions development using GitHub Codespaces.

## Features

The dev container provides:

- ✅ **Azure Functions Core Tools v4** - For local debugging and testing
- ✅ **Azure CLI** - For Azure resource management  
- ✅ **.NET 8.0 SDK** - For building the Azure Functions app
- ✅ **VS Code Extensions** - Azure Functions, C#, and development tools
- ✅ **F5 Debugging** - One-click local debugging support
- ✅ **Port Forwarding** - Automatic forwarding of port 7071 for local testing

## Getting Started

1. **Open in Codespace**: Click "Code" → "Create codespace on main" in GitHub
2. **Wait for Setup**: The container will automatically install all dependencies
3. **Start Debugging**: Press `F5` or go to Run and Debug → "Launch Azure Functions"
4. **Test Function**: The function will be available at `http://localhost:7071`

## Local Development

If you prefer to work locally:

1. Install [Docker](https://www.docker.com/products/docker-desktop)
2. Install [VS Code](https://code.visualstudio.com/)
3. Install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
4. Open the project in VS Code
5. Click "Reopen in Container" when prompted

## Configuration Files

- `.devcontainer/devcontainer.json` - Main dev container configuration
- `.devcontainer/setup.sh` - Post-creation setup script
- `app/local.settings.json` - Azure Functions local configuration
- `app/.vscode/launch.json` - Debug configuration for F5 support

The dev container automatically configures everything needed for Azure Functions development, including proper port forwarding and VS Code settings.