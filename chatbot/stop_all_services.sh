#!/bin/bash

# 🛑 Master Service Manager - Stop All Services
# This script stops all running services cleanly

echo "🛑 Master Service Manager - Stop All Services"
echo "============================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to stop service
stop_service() {
    local service_name=$1
    local pid_file="logs/${service_name}_server.pid"
    
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        echo -e "\n${BLUE}🛑 Stopping $service_name (PID: $pid)...${NC}"
        
        if ps -p $pid > /dev/null; then
            kill $pid
            sleep 2
            
            if ps -p $pid > /dev/null; then
                echo -e "${YELLOW}⚠️  Force killing $service_name...${NC}"
                kill -9 $pid
            fi
            
            echo -e "${GREEN}✅ $service_name stopped successfully${NC}"
        else
            echo -e "${YELLOW}⚠️  $service_name was not running${NC}"
        fi
        
        rm -f "$pid_file"
    else
        echo -e "\n${YELLOW}⚠️  No PID file found for $service_name${NC}"
        
        # Try to find and kill by process name
        case $service_name in
            "Website")
                pkill -f "unified-server.js" 2>/dev/null
                pkill -f "start-server.sh" 2>/dev/null
                ;;
            "AI_Portal")
                pkill -f "app.py" 2>/dev/null
                ;;
            "Chatbot")
                pkill -f "app_runner_enhanced.py" 2>/dev/null
                pkill -f "app_runner_simple.py" 2>/dev/null
                ;;
        esac
        
        echo -e "${GREEN}✅ Attempted to stop $service_name${NC}"
    fi
}

# Check if logs directory exists
if [ ! -d "logs" ]; then
    echo -e "${YELLOW}⚠️  No logs directory found. No services appear to be running.${NC}"
    exit 0
fi

echo -e "${BLUE}🔍 Stopping all services...${NC}"

# Stop all services
stop_service "Website"
stop_service "AI_Portal"
stop_service "Chatbot"

echo ""
echo -e "${GREEN}🎉 All services stopped!${NC}"
echo ""

# Check if any processes are still running
echo -e "${BLUE}🔍 Checking for remaining processes...${NC}"
remaining=$(ps aux | grep -E "(unified-server|app.py|app_runner)" | grep -v grep | wc -l)

if [ $remaining -eq 0 ]; then
    echo -e "${GREEN}✅ All services stopped successfully${NC}"
else
    echo -e "${YELLOW}⚠️  $remaining processes still running${NC}"
    ps aux | grep -E "(unified-server|app.py|app_runner)" | grep -v grep
fi

echo ""
echo -e "${BLUE}💡 To start all services again: ./start_all_services.sh${NC}"
