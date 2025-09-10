#!/bin/bash

# Central Server Management Hub Launcher
# This script starts the central hub that manages all AI projects

echo "🚀 Starting Central Server Management Hub..."

# Check if we're in the right directory
if [ ! -f "central-server-manager.js" ]; then
    echo "❌ Error: central-server-manager.js not found in current directory"
    echo "Please run this script from the ServerHub directory"
    exit 1
fi

# Check if Node.js is available
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed or not in PATH"
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 14 ]; then
    echo "❌ Error: Node.js version 14 or higher is required"
    echo "Current version: $(node --version)"
    exit 1
fi

echo "✅ Node.js version: $(node --version)"

# Kill any existing processes on port 8081 (hub port)
if lsof -ti:8081 > /dev/null 2>&1; then
    echo "🔪 Killing existing process on port 8081..."
    lsof -ti:8081 | xargs kill -9 2>/dev/null || true
    sleep 2
fi

# Start the central server manager
echo "🌐 Starting Central Server Manager..."
echo "📁 Projects root: $(dirname $(pwd))"
echo ""

node central-server-manager.js 