#!/bin/bash

echo "🚀 Setting up Futuristic Log Dashboard..."
echo "=========================================="

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3 first."
    exit 1
fi

echo "✅ Node.js and Python 3 are installed"

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Failed to install frontend dependencies"
    exit 1
fi

echo "✅ Frontend dependencies installed"

# Create and activate virtual environment for backend
echo "🐍 Setting up Python virtual environment..."
cd backend

# Remove existing venv if it exists
if [ -d "venv" ]; then
    echo "🗑️  Removing existing virtual environment..."
    rm -rf venv
fi

# Create new virtual environment
python3 -m venv venv

if [ $? -ne 0 ]; then
    echo "❌ Failed to create virtual environment"
    exit 1
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install backend dependencies
echo "📦 Installing backend dependencies..."
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "❌ Failed to install backend dependencies"
    exit 1
fi

# Deactivate virtual environment
deactivate

cd ..

echo "✅ Backend dependencies installed in virtual environment"

# Create necessary directories
echo "📁 Creating directories..."
mkdir -p ../chatbot_logs
mkdir -p build

echo "✅ Directories created"

echo ""
echo "🎉 Setup complete!"
echo "=========================================="
echo ""
echo "To start the dashboard:"
echo "1. Start the backend:   cd backend && source venv/bin/activate && python3 app.py"
echo "2. Start the frontend:  npm start"
echo ""
echo "Or use the start script:"
echo "   ./start.sh"
echo ""
echo "The dashboard will be available at:"
echo "   Frontend: http://localhost:3000"
echo "   Backend:  http://localhost:5002"
echo ""
echo "Make sure your chatbot services are running on:"
echo "   Chatbot API: http://localhost:8080"
echo "   Web Interface: http://localhost:5001"
echo "" 