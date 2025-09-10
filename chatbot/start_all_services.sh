#!/bin/bash

# 🚀 Master Service Manager - Start All Services
# This script starts all three services on separate ports

echo "🚀 Master Service Manager"
echo "========================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check if port is available
check_port() {
    local port=$1
    if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null ; then
        echo -e "${RED}❌ Port $port is already in use${NC}"
        return 1
    else
        echo -e "${GREEN}✅ Port $port is available${NC}"
        return 0
    fi
}

# Function to start service
start_service() {
    local service_name=$1
    local port=$2
    local command=$3
    local directory=$4
    
    echo -e "\n${BLUE}🚀 Starting $service_name on port $port...${NC}"
    
    if [ ! -d "$directory" ]; then
        echo -e "${RED}❌ Directory not found: $directory${NC}"
        return 1
    fi
    
    cd "$directory"
    
    # Check if port is available
    if ! check_port $port; then
        echo -e "${YELLOW}⚠️  Skipping $service_name - port $port is busy${NC}"
        return 1
    fi
    
    # Start the service in background
    echo -e "${BLUE}📁 Working directory: $(pwd)${NC}"
    echo -e "${BLUE}⚡ Command: $command${NC}"
    
    # Start service in background
    eval "$command" > "../logs/${service_name}_server.log" 2>&1 &
    local pid=$!
    
    # Wait a moment and check if it started
    sleep 2
    if ps -p $pid > /dev/null; then
        echo -e "${GREEN}✅ $service_name started successfully (PID: $pid)${NC}"
        echo $pid > "../logs/${service_name}_server.pid"
    else
        echo -e "${RED}❌ Failed to start $service_name${NC}"
        return 1
    fi
    
    cd - > /dev/null
}

# Create logs directory
mkdir -p logs

echo -e "${BLUE}🔍 Checking current port usage...${NC}"
echo ""

# Check all relevant ports
check_port 4000
check_port 5001  
check_port 9999
check_port 5000

echo ""
echo -e "${BLUE}📋 Service Configuration:${NC}"
echo "   🌐 Website Server: Port 4000 (Node.js)"
echo "   🤖 AI Portal: Port 5001 (Python Flask)"
echo "   💬 Chatbot: Port 9999 (Python Flask)"
echo ""

# Start Website Server
start_service "Website" 4000 "node server/unified-server.js" "Website"

# Start AI Portal
start_service "AI_Portal" 5001 "source venv/bin/activate && python app.py" "../AI_Portal"

# Start Chatbot
start_service "Chatbot" 9999 "source venv/bin/activate && python api-endpoints-backend-services/app_runner_enhanced.py ayush_porfolio" "."

echo ""
echo -e "${GREEN}🎉 All services started!${NC}"
echo ""
echo -e "${BLUE}📊 Service Status:${NC}"
echo "   🌐 Website: http://localhost:4000"
echo "   🤖 AI Portal: http://localhost:5001"
echo "   💬 Chatbot: http://localhost:9999"
echo ""
echo -e "${BLUE}📁 Logs:${NC}"
echo "   📄 Website: logs/Website_server.log"
echo "   📄 AI Portal: logs/AI_Portal_server.log"
echo "   📄 Chatbot: logs/Chatbot_server.log"
echo ""
echo -e "${YELLOW}💡 To stop all services: ./stop_all_services.sh${NC}"
echo -e "${YELLOW}💡 To check status: ./check_service_status.sh${NC}"
