#!/bin/bash

echo "🚀 Starting ALL Servers - Multi-Service Launch"
echo "=============================================="
echo ""

# Function to cleanup background processes
cleanup() {
    echo ""
    echo "🛑 Stopping all services..."
    
    # Kill all background processes
    if [ ! -z "$SIMPLE_TEST_PID" ]; then
        echo "🛑 Stopping Simple Test Server (PID: $SIMPLE_TEST_PID)"
        kill $SIMPLE_TEST_PID 2>/dev/null
    fi
    
    if [ ! -z "$LOCAL_CHATBOT_PID" ]; then
        echo "🛑 Stopping Local Chatbot (PID: $LOCAL_CHATBOT_PID)"
        kill $LOCAL_CHATBOT_PID 2>/dev/null
    fi
    
    if [ ! -z "$WEB_CHAT_PID" ]; then
        echo "🛑 Stopping Web Chat Interface (PID: $WEB_CHAT_PID)"
        kill $WEB_CHAT_PID 2>/dev/null
    fi
    
    if [ ! -z "$MINIMAL_RUNNER_PID" ]; then
        echo "🛑 Stopping Minimal Runner (PID: $MINIMAL_RUNNER_PID)"
        kill $MINIMAL_RUNNER_PID 2>/dev/null
    fi
    
    if [ ! -z "$ULTRA_ARCH_PID" ]; then
        echo "🛑 Stopping Ultra Architecture Server (PID: $ULTRA_ARCH_PID)"
        kill $ULTRA_ARCH_PID 2>/dev/null
    fi
    
    if [ ! -z "$WEBSITE_PID" ]; then
        echo "🛑 Stopping Website Server (PID: $WEBSITE_PID)"
        kill $WEBSITE_PID 2>/dev/null
    fi
    
    if [ ! -z "$AI_PORTAL_PID" ]; then
        echo "🛑 Stopping AI Portal (PID: $AI_PORTAL_PID)"
        kill $AI_PORTAL_PID 2>/dev/null
    fi
    
    if [ ! -z "$LOG_DASHBOARD_PID" ]; then
        echo "🛑 Stopping Log Dashboard (PID: $LOG_DASHBOARD_PID)"
        kill $LOG_DASHBOARD_PID 2>/dev/null
    fi
    
    echo "✅ All services stopped"
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Function to check if port is available
check_port() {
    local port=$1
    if lsof -ti:$port > /dev/null 2>&1; then
        echo "⚠️  Port $port is already in use"
        return 1
    fi
    return 0
}

# Function to start a server with error handling
start_server() {
    local name=$1
    local command=$2
    local port=$3
    local pid_var=$4
    
    echo "🚀 Starting $name..."
    
    if ! check_port $port; then
        echo "❌ Cannot start $name - port $port is busy"
        return 1
    fi
    
    # Start the server in background
    eval "$command" &
    local pid=$!
    
    # Store the PID
    eval "$pid_var=$pid"
    
    # Wait a moment to see if it starts successfully
    sleep 2
    
    if kill -0 $pid 2>/dev/null; then
        echo "✅ $name started successfully (PID: $pid, Port: $port)"
        return 0
    else
        echo "❌ $name failed to start"
        return 1
    fi
}

echo "🔍 Checking available ports..."
echo ""

# Start Simple Test Server (Port 8080)
start_server "Simple Test Server" "python3 simple_test_server.py" 8080 SIMPLE_TEST_PID

# Start Local Chatbot (Port 8080) - This will conflict, so we'll use a different port
if [ ! -z "$SIMPLE_TEST_PID" ]; then
    echo "⚠️  Local Chatbot port 8080 is busy, using port 8081 instead"
    start_server "Local Chatbot" "python3 simple_local_chatbot.py --port 8081" 8081 LOCAL_CHATBOT_PID
else
    start_server "Local Chatbot" "python3 simple_local_chatbot.py" 8080 LOCAL_CHATBOT_PID
fi

# Start Web Chat Interface (Port 5001)
start_server "Web Chat Interface" "python3 web_chat_interface.py" 5001 WEB_CHAT_PID

# Start Minimal Runner (Port 5000)
start_server "Minimal Runner" "python3 run_minimal.py" 5000 MINIMAL_RUNNER_PID

# Start Ultra Architecture Server (Port 6005)
start_server "Ultra Architecture Server" "python3 launch_ultra_architecture.py" 6005 ULTRA_ARCH_PID

# Start Website Server (Port 4000)
if [ -f "Website - main website project/start-website-server.sh" ]; then
    start_server "Website Server" "cd 'Website - main website project' && ./start-website-server.sh" 4000 WEBSITE_PID
else
    echo "⚠️  Website server script not found"
fi

# Start AI Portal (Port 5001) - This will conflict with Web Chat Interface
if [ ! -z "$WEB_CHAT_PID" ]; then
    echo "⚠️  AI Portal port 5001 is busy, using port 5003 instead"
    start_server "AI Portal" "cd 'AI_Portal - AI project management portal' && source venv/bin/activate && python app.py --port 5003" 5003 AI_PORTAL_PID
else
    start_server "AI Portal" "cd 'AI_Portal - AI project management portal' && source venv/bin/activate && python app.py" 5001 AI_PORTAL_PID
fi

# Start Log Dashboard (Ports 3000, 5002)
if [ -f "futuristic_log_dashboard/start.sh" ]; then
    echo "🚀 Starting Log Dashboard (Ports 3000, 5002)..."
    cd futuristic_log_dashboard
    ./start.sh &
    LOG_DASHBOARD_PID=$!
    cd ..
    
    sleep 3
    if kill -0 $LOG_DASHBOARD_PID 2>/dev/null; then
        echo "✅ Log Dashboard started successfully (PID: $LOG_DASHBOARD_PID)"
    else
        echo "❌ Log Dashboard failed to start"
    fi
else
    echo "⚠️  Log Dashboard script not found"
fi

echo ""
echo "🎉 All servers launched!"
echo "========================"
echo ""
echo "📱 Available Services:"
echo "   Simple Test Server:     http://localhost:8080"
if [ ! -z "$LOCAL_CHATBOT_PID" ]; then
    if [ ! -z "$SIMPLE_TEST_PID" ]; then
        echo "   Local Chatbot:          http://localhost:8081"
    else
        echo "   Local Chatbot:          http://localhost:8080"
    fi
fi
echo "   Web Chat Interface:     http://localhost:5001"
echo "   Minimal Runner:         http://localhost:5000"
echo "   Ultra Architecture:     http://localhost:6005"
echo "   Website Server:         http://localhost:4000"
if [ ! -z "$AI_PORTAL_PID" ]; then
    if [ ! -z "$WEB_CHAT_PID" ]; then
        echo "   AI Portal:              http://localhost:5003"
    else
        echo "   AI Portal:              http://localhost:5001"
    fi
fi
echo "   Log Dashboard Frontend: http://localhost:3000"
echo "   Log Dashboard Backend:  http://localhost:5002"
echo ""
echo "🔑 Health Checks:"
echo "   Simple Test Server:     http://localhost:8080/health"
if [ ! -z "$LOCAL_CHATBOT_PID" ]; then
    if [ ! -z "$SIMPLE_TEST_PID" ]; then
        echo "   Local Chatbot:          http://localhost:8081/health"
    else
        echo "   Local Chatbot:          http://localhost:8080/health"
    fi
fi
echo "   Web Chat Interface:     http://localhost:5001/health"
echo "   Minimal Runner:         http://localhost:5000/api/admin"
echo "   Ultra Architecture:     http://localhost:6005/health"
echo ""
echo "📊 Process IDs:"
if [ ! -z "$SIMPLE_TEST_PID" ]; then echo "   Simple Test Server:     $SIMPLE_TEST_PID"; fi
if [ ! -z "$LOCAL_CHATBOT_PID" ]; then echo "   Local Chatbot:          $LOCAL_CHATBOT_PID"; fi
if [ ! -z "$WEB_CHAT_PID" ]; then echo "   Web Chat Interface:     $WEB_CHAT_PID"; fi
if [ ! -z "$MINIMAL_RUNNER_PID" ]; then echo "   Minimal Runner:         $MINIMAL_RUNNER_PID"; fi
if [ ! -z "$ULTRA_ARCH_PID" ]; then echo "   Ultra Architecture:     $ULTRA_ARCH_PID"; fi
if [ ! -z "$WEBSITE_PID" ]; then echo "   Website Server:         $WEBSITE_PID"; fi
if [ ! -z "$AI_PORTAL_PID" ]; then echo "   AI Portal:              $AI_PORTAL_PID"; fi
if [ ! -z "$LOG_DASHBOARD_PID" ]; then echo "   Log Dashboard:          $LOG_DASHBOARD_PID"; fi
echo ""
echo "💡 Press Ctrl+C to stop all servers"
echo ""

# Wait for user to stop
wait

