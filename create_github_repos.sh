#!/bin/bash

# GitHub Repository Creation Script
# This script provides commands to create all the required repositories

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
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

# Repository definitions
REPOS=(
    "ayush-avatar-generator:Avatar generation system with AI-powered customization"
    "ayush-chatbot-generator:Chatbot generation framework with customizable AI assistants"
    "ayush-log-dashboard:Futuristic logging dashboard with real-time monitoring"
    "ayush-log-dashboard-advanced:Advanced logging dashboard with enhanced features"
    "ayush-news-app:News aggregation application with AI-powered content curation"
    "ayush-automation-scripts:Automation and utility scripts for development workflow"
    "ayush-visual-assets:Visual assets and design resources"
    "ayush-visual-design:Visual design and graphics creation tools"
    "ayush-website:Main website project with modern UI/UX"
    "ayush-website-main:Primary website with enhanced features and integrations"
    "ayush-serverhub-backup:Server hub backup files and configurations"
    "ayush-serverhub:Server management hub for centralized control"
    "ayush-agentic-chatbot:Autonomous AI assistant system with agentic capabilities"
)

show_manual_instructions() {
    print_header "Manual GitHub Repository Creation"
    echo
    echo "Since your Personal Access Token doesn't have repository creation permissions,"
    echo "you'll need to create these repositories manually on GitHub.com"
    echo
    echo "Go to: https://github.com/new"
    echo
    echo "Create these repositories:"
    echo
    
    for repo in "${REPOS[@]}"; do
        repo_name="${repo%:*}"
        description="${repo#*:}"
        echo "Repository: $repo_name"
        echo "Description: $description"
        echo "URL: https://github.com/ayushshrivastava043/$repo_name"
        echo "---"
    done
    
    echo
    echo "After creating all repositories, run:"
    echo "  ./setup_selected_repos.sh push ayushshrivastava043"
}

show_gh_commands() {
    print_header "GitHub CLI Commands (if you have proper permissions)"
    echo
    echo "If you want to try GitHub CLI commands, first ensure your token has 'repo' scope:"
    echo "  https://github.com/settings/tokens"
    echo
    echo "Then run these commands:"
    echo
    
    for repo in "${REPOS[@]}"; do
        repo_name="${repo%:*}"
        description="${repo#*:}"
        echo "gh repo create $repo_name --public --description \"$description\""
    done
}

show_quick_create() {
    print_header "Quick Repository Creation"
    echo
    echo "You can also create repositories quickly by visiting these URLs:"
    echo
    
    for repo in "${REPOS[@]}"; do
        repo_name="${repo%:*}"
        echo "https://github.com/new?name=$repo_name"
    done
}

show_help() {
    echo "GitHub Repository Creation Helper"
    echo
    echo "Usage: $0 [option]"
    echo
    echo "Options:"
    echo "  manual     Show manual creation instructions"
    echo "  gh         Show GitHub CLI commands"
    echo "  quick      Show quick creation URLs"
    echo "  all        Show all options"
    echo "  help       Show this help message"
    echo
    echo "Examples:"
    echo "  $0 manual"
    echo "  $0 gh"
    echo "  $0 quick"
}

# Main script logic
case "${1:-all}" in
    "manual")
        show_manual_instructions
        ;;
    "gh")
        show_gh_commands
        ;;
    "quick")
        show_quick_create
        ;;
    "all")
        show_manual_instructions
        echo
        show_gh_commands
        echo
        show_quick_create
        ;;
    "help"|*)
        show_help
        ;;
esac
