#!/bin/bash

echo "🌐 Testing Website Project Independently"
echo "========================================"
echo ""

echo "📁 Website Directory Structure:"
ls -la ../Website/server/
echo ""

echo "🔍 Checking for index.html:"
ls -la ../Website/index.html 2>/dev/null && echo "✅ Found index.html" || echo "❌ No index.html found"
echo ""

echo "🚀 Starting Website Server..."
echo "Command: cd ../Website && node server/unified-server.js"
echo ""
echo "💡 You can now:"
echo "1. Run this command in a separate terminal:"
echo "   cd /Users/ayush/AI_Projects/Website && node server/unified-server.js"
echo ""
echo "2. Or test with custom port:"
echo "   cd /Users/ayush/AI_Projects/Website && PORT=8000 node server/unified-server.js"
echo ""
echo "3. Then open browser to:"
echo "   http://localhost:4000/ (default)"
echo "   http://localhost:8000/ (if using custom port)"
echo ""
echo "🔧 To stop: Press Ctrl+C in the terminal running the server" 