#!/bin/bash

# Git Repository Management Script for AI_Projects Workspace
# Usage: ./manage_git_repos.sh [command] [options]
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

# Function to show status of all repositories
show_status() {
    print_header "Git Repositories Status"
    local has_changes=false
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "$repo_name"
            
            cd "$repo"
            if [ -n "$(git status --porcelain)" ]; then
                print_warning "Has uncommitted changes:"
                git status --short
                has_changes=true
            else
                print_status "Clean working directory"
            fi
            cd ..
            echo
        fi
    done < <(get_git_repos)
    
    if [ "$has_changes" = false ]; then
        print_status "All repositories are clean!"
    fi
}

# Function to add all files to repositories
add_all() {
    print_header "Adding All Files to Repositories"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "Processing $repo_name"
            
            cd "$repo"
            if [ -n "$(git status --porcelain)" ]; then
                git add .
                print_status "Added all files to $repo_name"
            else
                print_warning "No changes to add in $repo_name"
            fi
            cd ..
        fi
    done < <(get_git_repos)
}

# Function to commit all repositories
commit_all() {
    local message="$1"
    if [ -z "$message" ]; then
        message="Update - $(date '+%Y-%m-%d %H:%M:%S')"
    fi
    
    print_header "Committing All Repositories"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "Processing $repo_name"
            
            cd "$repo"
            if [ -n "$(git status --porcelain)" ]; then
                git commit -m "$message"
                print_status "Committed changes in $repo_name"
            else
                print_warning "No changes to commit in $repo_name"
            fi
            cd ..
        fi
    done < <(get_git_repos)
}

# Function to show repository information
show_info() {
    print_header "Repository Information"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            print_header "$repo_name"
            
            cd "$repo"
            echo "Branch: $(git branch --show-current)"
            echo "Last commit: $(git log -1 --format='%h - %s (%cr)')"
            echo "Files: $(git ls-files | wc -l | tr -d ' ')"
            cd ..
            echo
        fi
    done < <(get_git_repos)
}

# Function to create .gitignore files
create_gitignore() {
    print_header "Creating .gitignore Files"
    
    while IFS= read -r repo; do
        if [ -n "$repo" ]; then
            repo_name=$(basename "$repo")
            
            cd "$repo"
            if [ ! -f ".gitignore" ]; then
                cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
venv/
.venv/
.env
*.egg-info/

# Node.js
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*
package-lock.json

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log
logs/

# Database
*.db
*.sqlite

# Temporary files
*.tmp
*.temp

# Build files
build/
dist/
*.pyc
EOF
                print_status "Created .gitignore for $repo_name"
            else
                print_warning ".gitignore already exists in $repo_name"
            fi
            cd ..
        fi
    done < <(get_git_repos)
}

# Function to show help
show_help() {
    echo "Git Repository Management Script"
    echo
    echo "Usage: $0 [command] [options]"
    echo
    echo "Commands:"
    echo "  status              Show status of all repositories"
    echo "  add                 Add all files to repositories"
    echo "  commit [message]    Commit all repositories with optional message"
    echo "  info                Show repository information"
    echo "  gitignore           Create .gitignore files for all repositories"
    echo "  help                Show this help message"
    echo
    echo "Examples:"
    echo "  $0 status"
    echo "  $0 add"
    echo "  $0 commit 'Add new features'"
    echo "  $0 info"
    echo "  $0 gitignore"
}

# Main script logic
case "${1:-help}" in
    "status")
        show_status
        ;;
    "add")
        add_all
        ;;
    "commit")
        commit_all "$2"
        ;;
    "info")
        show_info
        ;;
    "gitignore")
        create_gitignore
        ;;
    "help"|*)
        show_help
        ;;
esac
