#!/bin/bash

# Master Launcher Script for Centralized Automation
# This script provides unified access to all automation scripts

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Get the parent directory (AI_Projects)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"

print_header "AI Projects Master Launcher"
echo "📍 Automation Directory: $SCRIPT_DIR"
echo "📍 Parent Directory: $PARENT_DIR"
echo ""

# Function to run script with proper path resolution
run_script() {
    local script_path="$1"
    local description="$2"
    
    if [ ! -f "$script_path" ]; then
        print_error "Script not found: $script_path"
        return 1
    fi
    
    print_status "Running: $description"
    echo "   Script: $script_path"
    echo ""
    
    # Change to parent directory and run script
    cd "$PARENT_DIR"
    bash "$script_path" "$@"
}

# Function to show available commands
show_help() {
    echo "Available commands:"
    echo ""
    echo "🌐 WEBSITE COMMANDS:"
    echo "  website start-server          - Start website server (port 4000)"
    echo "  website start-chatbot         - Start chatbot server"
    echo "  website start-enhanced        - Start enhanced AI portal (port 6000)"
    echo "  website start-simple          - Start simple AI portal (port 6000)"
    echo "  website start-working         - Start working AI portal (port 6000)"
    echo "  website setup                 - Setup website project"
    echo "  website deploy                - Deploy website project"
    echo ""
    echo "🤖 AI PORTAL COMMANDS:"
    echo "  ai-portal launch-exact        - Launch exact design match portal (port 3030)"
    echo "  ai-portal launch-personal     - Launch personal AI command center (port 3030)"
    echo "  ai-portal launch-real         - Launch real portal with animations (port 3030)"
    echo "  ai-portal launch-step1        - Launch step 1 portal"
    echo "  ai-portal launch-v2           - Launch version 2 portal"
    echo ""
    echo "💬 CHATBOT COMMANDS:"
    echo "  chatbot start-all             - Start all chatbot services"
    echo "  chatbot stop-all              - Stop all chatbot services"
    echo "  chatbot setup                 - Setup local chatbot"
    echo "  chatbot status                - Check service status"
    echo "  chatbot launch-agentic        - Launch agentic chatbot"
    echo "  chatbot launch-dashboard      - Launch chatbot dashboard"
    echo ""
    echo "📊 LOG DASHBOARD COMMANDS:"
    echo "  log-dashboard setup           - Setup log dashboard"
    echo "  log-dashboard start            - Start log dashboard"
    echo ""
    echo "🖥️  SERVER MANAGEMENT COMMANDS:"
    echo "  server status                 - Check project status"
    echo "  server test-website           - Test website functionality"
    echo "  server start-hub              - Start server hub"
    echo ""
    echo "🚀 SYSTEM COMMANDS:"
    echo "  system start-all              - Start all servers"
    echo "  system launch-ultra           - Launch ultra architecture"
    echo "  git [command]                 - Run Git automation commands"
    echo ""
    echo "📋 GENERAL COMMANDS:"
    echo "  help                          - Show this help"
    echo "  list                          - List all available scripts"
    echo ""
    echo "Usage: ./master_launcher.sh [category] [command] [args...]"
    echo ""
    echo "Examples:"
    echo "  ./master_launcher.sh website start-enhanced"
    echo "  ./master_launcher.sh ai-portal launch-exact"
    echo "  ./master_launcher.sh chatbot start-all"
    echo "  ./master_launcher.sh system start-all"
}

# Function to list all available scripts
list_scripts() {
    print_header "Available Scripts"
    echo ""
    
    echo "🌐 Website Scripts:"
    ls -la website/*.sh 2>/dev/null | awk '{print "  " $9}' | sed 's/website\///g' | sed 's/\.sh$//g'
    echo ""
    
    echo "🤖 AI Portal Scripts:"
    ls -la ai-portal/*.sh 2>/dev/null | awk '{print "  " $9}' | sed 's/ai-portal\///g' | sed 's/\.sh$//g'
    echo ""
    
    echo "💬 Chatbot Scripts:"
    ls -la chatbot/*.sh 2>/dev/null | awk '{print "  " $9}' | sed 's/chatbot\///g' | sed 's/\.sh$//g'
    echo ""
    
    echo "📊 Log Dashboard Scripts:"
    ls -la log-dashboard/*.sh 2>/dev/null | awk '{print "  " $9}' | sed 's/log-dashboard\///g' | sed 's/\.sh$//g'
    echo ""
    
    echo "🖥️  Server Management Scripts:"
    ls -la server-management/*.sh 2>/dev/null | awk '{print "  " $9}' | sed 's/server-management\///g' | sed 's/\.sh$//g'
    echo ""
    
    echo "🚀 System Scripts:"
    ls -la *.sh 2>/dev/null | grep -v master_launcher.sh | awk '{print "  " $9}' | sed 's/\.sh$//g'
}

# Main command processing
case "$1" in
    "website")
        case "$2" in
            "start-server")
                run_script "website/start-website-server.sh" "Website Server Startup"
                ;;
            "start-chatbot")
                run_script "website/start-chatbot-server.sh" "Chatbot Server Startup"
                ;;
            "start-enhanced")
                run_script "website/start_enhanced_portal.sh" "Enhanced AI Portal Startup"
                ;;
            "start-simple")
                run_script "website/start_simple_portal.sh" "Simple AI Portal Startup"
                ;;
            "start-working")
                run_script "website/start_working_portal.sh" "Working AI Portal Startup"
                ;;
            "setup")
                run_script "website/setup.sh" "Website Setup"
                ;;
            "deploy")
                run_script "website/deploy.sh" "Website Deployment"
                ;;
            *)
                print_error "Unknown website command: $2"
                echo "Available website commands: start-server, start-chatbot, start-enhanced, start-simple, start-working, setup, deploy"
                exit 1
                ;;
        esac
        ;;
    "ai-portal")
        case "$2" in
            "launch-exact")
                run_script "ai-portal/launch_exact.sh" "AI Portal - Exact Design Match"
                ;;
            "launch-personal")
                run_script "ai-portal/launch_personal_portal.sh" "AI Portal - Personal Command Center"
                ;;
            "launch-real")
                run_script "ai-portal/launch_real_portal.sh" "AI Portal - Real Portal with Animations"
                ;;
            "launch-step1")
                run_script "ai-portal/launch_step1.sh" "AI Portal - Step 1 Launch"
                ;;
            "launch-v2")
                run_script "ai-portal/launch_v2.sh" "AI Portal - Version 2 Launch"
                ;;
            *)
                print_error "Unknown ai-portal command: $2"
                echo "Available ai-portal commands: launch-exact, launch-personal, launch-real, launch-step1, launch-v2"
                exit 1
                ;;
        esac
        ;;
    "chatbot")
        case "$2" in
            "start-all")
                run_script "chatbot/start_all_services.sh" "Chatbot - Start All Services"
                ;;
            "stop-all")
                run_script "chatbot/stop_all_services.sh" "Chatbot - Stop All Services"
                ;;
            "setup")
                run_script "chatbot/setup_local_chatbot.sh" "Chatbot - Local Setup"
                ;;
            "status")
                run_script "chatbot/check_service_status.sh" "Chatbot - Service Status Check"
                ;;
            "launch-agentic")
                run_script "chatbot/launch_agentic_chatbot.sh" "Chatbot - Agentic Launch"
                ;;
            "launch-dashboard")
                run_script "chatbot/launch_dashboard.sh" "Chatbot - Dashboard Launch"
                ;;
            *)
                print_error "Unknown chatbot command: $2"
                echo "Available chatbot commands: start-all, stop-all, setup, status, launch-agentic, launch-dashboard"
                exit 1
                ;;
        esac
        ;;
    "log-dashboard")
        case "$2" in
            "setup")
                run_script "log-dashboard/setup.sh" "Log Dashboard - Setup"
                ;;
            "start")
                run_script "log-dashboard/start.sh" "Log Dashboard - Start"
                ;;
            *)
                print_error "Unknown log-dashboard command: $2"
                echo "Available log-dashboard commands: setup, start"
                exit 1
                ;;
        esac
        ;;
    "server")
        case "$2" in
            "status")
                run_script "server-management/project-status.sh" "Server - Project Status Check"
                ;;
            "test-website")
                run_script "server-management/test-website.sh" "Server - Website Test"
                ;;
            "start-hub")
                run_script "server-management/start-hub.sh" "Server - Hub Startup"
                ;;
            *)
                print_error "Unknown server command: $2"
                echo "Available server commands: status, test-website, start-hub"
                exit 1
                ;;
        esac
        ;;
    "system")
        case "$2" in
            "start-all")
                run_script "start_all_servers.sh" "System - Start All Servers"
                ;;
            "launch-ultra")
                run_script "launch_ultra_architecture.sh" "System - Launch Ultra Architecture"
                ;;
            *)
                print_error "Unknown system command: $2"
                echo "Available system commands: start-all, launch-ultra"
                exit 1
                ;;
        esac
        ;;
    "git")
        shift
        run_script "unified_git_manager.sh" "Git Automation" "$@"
        ;;
    "help")
        show_help
        ;;
    "list")
        list_scripts
        ;;
    "")
        show_help
        ;;
    *)
        print_error "Unknown command: $1"
        echo ""
        show_help
        exit 1
        ;;
esac


