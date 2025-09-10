#!/bin/bash

echo "🚀 Independent Project Status Check"
echo "=================================="
echo ""

# Check what's currently running
echo "📊 Currently Running Servers:"
lsof -i -P | grep LISTEN | grep -v "rapportd\|GarageBan\|ControlCe" || echo "   No project servers running"
echo ""

echo "📁 Available Projects:"
echo ""

# Website
echo "🌐 Website Project:"
echo "   Location: /Users/ayush/AI_Projects/Website"
echo "   Server: unified-server.js"
echo "   Command: cd ../Website && node server/unified-server.js"
echo "   Expected: http://localhost:4000/"
echo ""

# Chatbot
echo "🤖 Chatbot Project:"
echo "   Location: /Users/ayush/AI_Projects/Chatbot"
echo "   Server: Bot/api/endpoints/app_runner_enhanced.py"
echo "   Command: cd ../Chatbot/Bot && python api/endpoints/app_runner_enhanced.py ayush_porfolio"
echo "   Expected: http://localhost:9999/"
echo ""

# News App
echo "📰 News App Project:"
echo "   Location: /Users/ayush/AI_Projects/News_app"
echo "   Server: Check package.json for scripts"
echo "   Command: cd ../News_app && npm start (or check npm scripts)"
echo "   Expected: http://localhost:3001/"
echo ""

echo "🔧 To test each project independently:"
echo "1. Open separate terminal windows"
echo "2. Navigate to each project directory"
echo "3. Run the server command manually"
echo "4. Test in browser"
echo ""
echo "💡 This way you can see exactly what works and what doesn't!" 