#!/bin/bash

# 📊 Master Service Manager - Check Service Status
# This script checks the status of all services

echo "📊 Master Service Manager - Service Status"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check service status
check_service() {
    local service_name=$1
    local port=$2
    local url=$3
    local pid_file="logs/${service_name}_server.pid"
    
    echo -e "\n${BLUE}🔍 Checking $service_name...${NC}"
    
    # Check if PID file exists
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        if ps -p $pid > /dev/null; then
            echo -e "   📋 PID: ${GREEN}$pid${NC}"
        else
            echo -e "   📋 PID: ${RED}Invalid (process not running)${NC}"
        fi
    else
        echo -e "   📋 PID: ${YELLOW}No PID file${NC}"
    fi
    
    # Check port
    if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null ; then
        echo -e "   🌐 Port $port: ${GREEN}Active${NC}"
        
        # Test HTTP response
        if command -v curl >/dev/null 2>&1; then
            response=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null || echo "000")
            if [ "$response" != "000" ]; then
                echo -e "   ✅ HTTP: ${GREEN}Responding (Status: $response)${NC}"
            else
                echo -e "   ❌ HTTP: ${RED}Not responding${NC}"
            fi
        fi
    else
        echo -e "   🌐 Port $port: ${RED}Not listening${NC}"
    fi
    
    # Check log file
    local log_file="logs/${service_name}_server.log"
    if [ -f "$log_file" ]; then
        local log_size=$(du -h "$log_file" | cut -f1)
        echo -e "   📄 Log: ${GREEN}Available (Size: $log_size)${NC}"
        
        # Show last few lines of log
        echo -e "   📝 Last log entries:"
        tail -3 "$log_file" | sed 's/^/      /'
    else
        echo -e "   📄 Log: ${YELLOW}Not available${NC}"
    fi
}

# Check if logs directory exists
if [ ! -d "logs" ]; then
    echo -e "${YELLOW}⚠️  No logs directory found. No services appear to be running.${NC}"
    exit 0
fi

echo -e "${BLUE}📋 Service Configuration:${NC}"
echo "   🌐 Website Server: Port 4000"
echo "   🤖 AI Portal: Port 5001"
echo "   💬 Chatbot: Port 9999"
echo ""

# Check all services
check_service "Website" 4000 "http://localhost:4000"
check_service "AI_Portal" 5001 "http://localhost:5001"
check_service "Chatbot" 9999 "http://localhost:9999"

echo ""
echo -e "${BLUE}🔍 Port Usage Summary:${NC}"
echo "Port 4000: $(lsof -Pi :4000 -sTCP:LISTEN -t 2>/dev/null | wc -l | tr -d ' ') processes"
echo "Port 5001: $(lsof -Pi :5001 -sTCP:LISTEN -t 2>/dev/null | wc -l | tr -d ' ') processes"
echo "Port 9999: $(lsof -Pi :9999 -sTCP:LISTEN -t 2>/dev/null | wc -l | tr -d ' ') processes"

echo ""
echo -e "${BLUE}💡 Commands:${NC}"
echo "   🚀 Start all: ./start_all_services.sh"
echo "   🛑 Stop all: ./stop_all_services.sh"
echo "   📊 Check status: ./check_service_status.sh"
