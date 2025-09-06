#!/bin/bash

# Remote Repository Setup Script for AI_Projects Workspace
# Usage: ./setup_remote_repos.sh [github_username] [action]
# Run from: Automation - AI project automation scripts/

set -e

# Get the parent directory (AI_Projects)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PARENT_DIR"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}=== $1 ===${NC}"
}

# Function to check if directory is a git repository
is_git_repo() {
    [ -d "$1/.git" ]
}

# Function to get all git repositories
get_git_repos() {
    find . -maxdepth 1 -type d -name "*" | grep -v "^\.$" | while read -r dir; do
        if is_git_repo "$dir"; then
            echo "$dir"
        fi
    done
}

# Function to convert directory name to repository name
get_repo_name() {
    local dir="$1"
    local name=$(basename "$dir")
    
    # Convert to lowercase and replace spaces with hyphens
    name=$(echo "$name" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g')
    
    # Remove special characters and keep only alphanumeric and hyphens
    name=$(echo "$name" | sed 's/[^a-z0-9-]//g')
    
    # Add prefix
    echo "ayush-$name"
}

# Function to show current remote status
show_remotes() {
    print_header "Current Remote Repository Status"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "$repo_name"
            
            cd "$repo"
            if git remote -v | grep -q origin; then
                print_status "Remote origin configured:"
                git remote -v
            else
                print_warning "No remote origin configured"
                suggested_name=$(get_repo_name "$repo")
                echo "Suggested repository name: $suggested_name"
            fi
            cd ..
            echo
        fi
    done < <(get_git_repos)
}

# Function to add remote origins
add_remotes() {
    local username="$1"
    if [ -z "$username" ]; then
        print_error "Please provide GitHub username"
        echo "Usage: $0 [username] add"
        exit 1
    fi
    
    print_header "Adding Remote Origins"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            suggested_name=$(get_repo_name "$repo")
            
            print_header "Processing $repo_name"
            
            cd "$repo"
            
            # Check if remote already exists
            if git remote -v | grep -q origin; then
                print_warning "Remote origin already exists:"
                git remote -v
            else
                # Add remote origin
                git remote add origin "https://github.com/$username/$suggested_name.git"
                print_status "Added remote origin: https://github.com/$username/$suggested_name.git"
            fi
            
            cd ..
            echo
        fi
    done < <(get_git_repos)
}

# Function to push all repositories
push_all() {
    print_header "Pushing All Repositories"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "Processing $repo_name"
            
            cd "$repo"
            
            # Check if remote exists
            if git remote -v | grep -q origin; then
                # Check if there are changes to push
                if [ -n "$(git status --porcelain)" ]; then
                    print_warning "Repository has uncommitted changes. Please commit first."
                    git status --short
                else
                    # Push to remote
                    if git push -u origin main 2>/dev/null || git push -u origin master 2>/dev/null; then
                        print_status "Successfully pushed $repo_name"
                    else
                        print_error "Failed to push $repo_name"
                    fi
                fi
            else
                print_warning "No remote origin configured for $repo_name"
            fi
            
            cd ..
            echo
        fi
    done < <(get_git_repos)
}

# Function to show setup instructions
show_setup_instructions() {
    print_header "GitHub Repository Setup Instructions"
    
    echo "1. Create GitHub repositories for each project:"
    echo
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            suggested_name=$(get_repo_name "$repo")
            repo_name=$(basename "$repo")
            echo "   - $repo_name → https://github.com/[username]/$suggested_name"
        fi
    done < <(get_git_repos)
    
    echo
    echo "2. Run this script to add remote origins:"
    echo "   ./setup_remote_repos.sh [your_github_username] add"
    echo
    echo "3. Commit and push your changes:"
    echo "   ./manage_git_repos.sh add"
    echo "   ./manage_git_repos.sh commit 'Initial commit'"
    echo "   ./setup_remote_repos.sh [your_github_username] push"
    echo
    echo "4. Or push individual repositories:"
    echo "   cd 'Website - main website project'"
    echo "   git add ."
    echo "   git commit -m 'Update website'"
    echo "   git push origin main"
}

# Function to show help
show_help() {
    echo "Remote Repository Setup Script"
    echo
    echo "Usage: $0 [username] [action]"
    echo
    echo "Actions:"
    echo "  status              Show current remote status"
    echo "  add [username]      Add remote origins for all repositories"
    echo "  push [username]      Push all repositories to remote"
    echo "  setup               Show setup instructions"
    echo "  help                Show this help message"
    echo
    echo "Examples:"
    echo "  $0 status"
    echo "  $0 ayushshrivastava add"
    echo "  $0 ayushshrivastava push"
    echo "  $0 setup"
}

# Main script logic
case "${1:-help}" in
    "status")
        show_remotes
        ;;
    "add")
        add_remotes "$2"
        ;;
    "push")
        push_all "$2"
        ;;
    "setup")
        show_setup_instructions
        ;;
    "help"|*)
        show_help
        ;;
esac
