#!/bin/bash

# 🏗️ ARCHITECTURAL DIAGRAM LAUNCHER
# ===================================

echo "🏗️  ARCHITECTURAL DIAGRAM SYSTEM"
echo "================================="
echo ""

# Check if we're in the right directory
if [ ! -f "config.yaml" ]; then
    echo "❌ Error: Please run this script from the architectural_diagrams directory"
    echo "   cd architectural_diagrams"
    echo "   ./launch_dashboard.sh"
    exit 1
fi

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python3 is not installed or not in PATH"
    exit 1
fi

echo "📁 Generating index page..."
python3 generators/architectural_diagram_generator.py

echo ""
echo "🚀 Starting dashboard server..."
echo "📱 Open your browser and go to: http://localhost:8080/outputs/00_index.html"
echo ""

# Start HTTP server
python3 -m http.server 8080
