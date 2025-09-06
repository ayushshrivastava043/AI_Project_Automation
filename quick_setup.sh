#!/bin/bash

# Quick Setup Script for AI_Projects Workspace
# This script helps you set up all repositories quickly
# Run from: Automation - AI project automation scripts/

set -e

# Get the parent directory (AI_Projects)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PARENT_DIR"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

# Check if username is provided
if [ -z "$1" ]; then
    echo "Usage: $0 [github_username]"
    echo "Example: $0 ayushshrivastava043"
    exit 1
fi

USERNAME="$1"

print_header "Quick Setup for AI_Projects Workspace"
echo "GitHub Username: $USERNAME"
echo

# Step 1: Create .gitignore files
print_header "Step 1: Creating .gitignore files"
./manage_git_repos.sh gitignore

# Step 2: Add all files
print_header "Step 2: Adding all files to repositories"
./manage_git_repos.sh add

# Step 3: Make initial commits
print_header "Step 3: Making initial commits"
./manage_git_repos.sh commit "Initial commit - Project setup"

# Step 4: Add remote origins
print_header "Step 4: Adding remote origins"
./setup_remote_repos.sh "$USERNAME" add

# Step 5: Show next steps
print_header "Next Steps"
echo "1. Create these repositories on GitHub:"
echo
echo "   ayush-website-main"
echo "   ayush-ai-portal"
echo "   ayush-agentic-chatbot"
echo "   ayush-chatbot-system"
echo "   ayush-avatar-generator"
echo "   ayush-chatbot-generator"
echo "   ayush-log-dashboard"
echo "   ayush-log-dashboard-advanced"
echo "   ayush-news-app"
echo "   ayush-server-hub"
echo "   ayush-website"
echo "   ayush-case-studies"
echo
echo "2. Then push all repositories:"
echo "   ./setup_remote_repos.sh $USERNAME push"
echo
echo "3. Or push individual repositories:"
echo "   cd 'Website - main website project'"
echo "   git push origin main"
echo
print_status "Setup complete! Create the GitHub repositories and then push."
