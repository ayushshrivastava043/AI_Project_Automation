#!/bin/bash

# Unified Git Management Script for AI Projects
# Combines repository management and branch management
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

# Selected projects mapping
PROJECTS=(
    "avatar:Avatar generator"
    "chatbot:chatbot-generator"
    "dashboard:futuristic_log_dashboard"
    "dashboard-advanced:futuristic_log_dashboard - advanced logging dashboard"
    "news:News_app - news aggregation application"
    "scripts:scripts - automation and utility scripts"
    "visual:Visual"
    "visual-design:Visual - visual design and graphics"
    "website:Website"
    "website-main:Website - main website project"
    "serverhub-backup:ServerHub_backup - server hub backup files"
    "serverhub:ServerHub - server management hub"
    "agentic:Agentic_Chatbot - autonomous AI assistant system"
)

show_help() {
    echo "Unified Git Management Script for AI Projects"
    echo
    echo "Usage: $0 [command] [options]"
    echo
    echo "REPOSITORY COMMANDS:"
    echo "  repo-status [repo]           - Show repository status"
    echo "  repo-status-all              - Show status of all repositories"
    echo "  repo-push [repo1] [repo2]     - Push specific repositories"
    echo "  repo-push-all                - Push all 13 selected repositories"
    echo "  repo-add [repo]               - Add files to repository"
    echo "  repo-commit [repo] [message]  - Commit changes in repository"
    echo
    echo "BRANCH COMMANDS:"
    echo "  branch-list [repo]            - List branches in repository"
    echo "  branch-create [repo] [name]   - Create new branch"
    echo "  branch-switch [repo] [name]   - Switch to branch"
    echo "  branch-push [repo] [name]     - Push branch to GitHub"
    echo "  branch-merge [repo] [name]    - Merge branch into main"
    echo "  branch-status [repo]          - Show current branch status"
    echo
    echo "UTILITY COMMANDS:"
    echo "  update-tokens                 - Update GitHub authentication"
    echo "  help                          - Show this help"
    echo
    echo "Examples:"
    echo "  $0 repo-status website-main"
    echo "  $0 repo-push avatar website-main"
    echo "  $0 branch-create website-main feature/new-design"
    echo "  $0 branch-merge website-main feature/new-design"
}

get_repo_dir() {
    local repo_key="$1"
    for mapping in "${PROJECTS[@]}"; do
        key="${mapping%:*}"
        dir="${mapping#*:}"
        if [ "$key" = "$repo_key" ]; then
            echo "$dir"
            return 0
        fi
    done
    return 1
}

# Repository functions
repo_status() {
    local repo_key="$1"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ]; then
        print_error "Unknown repository: $repo_key"
        return 1
    fi
    
    if [ ! -d "$repo_dir" ]; then
        print_error "Repository not found: $repo_dir"
        return 1
    fi
    
    print_header "Repository Status: $repo_dir"
    cd "$repo_dir"
    echo "Current branch: $(git branch --show-current)"
    echo "Status:"
    git status --short
    echo "Recent commits:"
    git log --oneline -3
    cd ..
}

repo_status_all() {
    print_header "All Repositories Status"
    for mapping in "${PROJECTS[@]}"; do
        key="${mapping%:*}"
        dir="${mapping#*:}"
        if [ -d "$dir" ]; then
            echo "--- $key ($dir) ---"
            cd "$dir"
            echo "Branch: $(git branch --show-current)"
            echo "Status: $(git status --porcelain | wc -l) changes"
            cd ..
        fi
    done
}

repo_push() {
    local repos=("$@")
    if [ ${#repos[@]} -eq 0 ]; then
        print_error "Please specify repositories to push"
        return 1
    fi
    
    print_header "Pushing Selected Repositories"
    for repo_key in "${repos[@]}"; do
        local repo_dir=$(get_repo_dir "$repo_key")
        if [ -n "$repo_dir" ] && [ -d "$repo_dir" ]; then
            print_header "Pushing $repo_dir"
            cd "$repo_dir"
            
            if [ -n "$(git status --porcelain)" ]; then
                git add .
                git commit -m "Update $repo_key - $(date '+%Y-%m-%d %H:%M:%S')"
            fi
            
            if git push origin main 2>/dev/null || git push origin master 2>/dev/null; then
                print_status "Successfully pushed $repo_dir"
            else
                print_error "Failed to push $repo_dir"
            fi
            cd ..
        else
            print_warning "Repository not found: $repo_key"
        fi
    done
}

repo_push_all() {
    print_header "Pushing All Selected Repositories"
    local all_repos=()
    for mapping in "${PROJECTS[@]}"; do
        all_repos+=("${mapping%:*}")
    done
    repo_push "${all_repos[@]}"
}

# Branch functions
branch_list() {
    local repo_key="$1"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ]; then
        print_error "Unknown repository: $repo_key"
        return 1
    fi
    
    if [ ! -d "$repo_dir" ]; then
        print_error "Repository not found: $repo_dir"
        return 1
    fi
    
    print_header "Branches in $repo_dir"
    cd "$repo_dir"
    echo "Local branches:"
    git branch
    echo
    echo "Remote branches:"
    git branch -r
    cd ..
}

branch_create() {
    local repo_key="$1"
    local branch_name="$2"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ] || [ -z "$branch_name" ]; then
        print_error "Usage: $0 branch-create [repo] [branch_name]"
        return 1
    fi
    
    print_header "Creating branch '$branch_name' in $repo_dir"
    cd "$repo_dir"
    
    if git checkout -b "$branch_name"; then
        print_status "Successfully created and switched to branch '$branch_name'"
    else
        print_error "Failed to create branch '$branch_name'"
        cd ..
        return 1
    fi
    
    cd ..
}

branch_switch() {
    local repo_key="$1"
    local branch_name="$2"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ] || [ -z "$branch_name" ]; then
        print_error "Usage: $0 branch-switch [repo] [branch_name]"
        return 1
    fi
    
    print_header "Switching to branch '$branch_name' in $repo_dir"
    cd "$repo_dir"
    
    if git checkout "$branch_name"; then
        print_status "Successfully switched to branch '$branch_name'"
    else
        print_error "Failed to switch to branch '$branch_name'"
        cd ..
        return 1
    fi
    
    cd ..
}

branch_push() {
    local repo_key="$1"
    local branch_name="$2"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ] || [ -z "$branch_name" ]; then
        print_error "Usage: $0 branch-push [repo] [branch_name]"
        return 1
    fi
    
    print_header "Pushing branch '$branch_name' to GitHub from $repo_dir"
    cd "$repo_dir"
    
    if git push -u origin "$branch_name"; then
        print_status "Successfully pushed branch '$branch_name' to GitHub"
    else
        print_error "Failed to push branch '$branch_name'"
        cd ..
        return 1
    fi
    
    cd ..
}

branch_merge() {
    local repo_key="$1"
    local branch_name="$2"
    local repo_dir=$(get_repo_dir "$repo_key")
    
    if [ -z "$repo_dir" ] || [ -z "$branch_name" ]; then
        print_error "Usage: $0 branch-merge [repo] [branch_name]"
        return 1
    fi
    
    print_header "Merging branch '$branch_name' into main in $repo_dir"
    cd "$repo_dir"
    
    git checkout main
    
    if git merge "$branch_name"; then
        print_status "Successfully merged '$branch_name' into main"
        
        if git push origin main; then
            print_status "Successfully pushed updated main to GitHub"
        else
            print_warning "Merged locally but failed to push to GitHub"
        fi
    else
        print_error "Failed to merge '$branch_name' into main"
        cd ..
        return 1
    fi
    
    cd ..
}

# Utility functions
update_tokens() {
    print_header "Updating GitHub Authentication"
    
    TOKEN=$(gh auth token 2>/dev/null)
    if [ -z "$TOKEN" ]; then
        print_error "Could not get GitHub token. Please run 'gh auth login' first."
        return 1
    fi
    
    for mapping in "${PROJECTS[@]}"; do
        key="${mapping%:*}"
        dir="${mapping#*:}"
        repo_name="ayush-${key//-/-}"
        
        if [ -d "$dir" ]; then
            cd "$dir"
            NEW_URL="https://ayushshrivastava043:${TOKEN}@github.com/ayushshrivastava043/${repo_name}.git"
            git remote remove origin 2>/dev/null || true
            git remote add origin "$NEW_URL"
            print_status "Updated remote URL for $dir"
            cd ..
        fi
    done
    
    print_status "All remote URLs updated successfully!"
}

# Main script logic
case "${1:-help}" in
    "repo-status")
        repo_status "$2"
        ;;
    "repo-status-all")
        repo_status_all
        ;;
    "repo-push")
        shift
        repo_push "$@"
        ;;
    "repo-push-all")
        repo_push_all
        ;;
    "branch-list")
        branch_list "$2"
        ;;
    "branch-create")
        branch_create "$2" "$3"
        ;;
    "branch-switch")
        branch_switch "$2" "$3"
        ;;
    "branch-push")
        branch_push "$2" "$3"
        ;;
    "branch-merge")
        branch_merge "$2" "$3"
        ;;
    "update-tokens")
        update_tokens
        ;;
    "help"|*)
        show_help
        ;;
esac
