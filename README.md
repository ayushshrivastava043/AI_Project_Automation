# Automation - AI Project Automation Scripts

This project contains all the automation scripts for managing AI_Projects repositories and branches.

## 🛠️ **Available Scripts**

### **1. `unified_git_manager.sh` - Main Git Tool**
The primary script that handles both repository and branch operations.

**Repository Commands:**
```bash
./unified_git_manager.sh repo-status [repo]           # Show repository status
./unified_git_manager.sh repo-status-all              # Show status of all repositories
./unified_git_manager.sh repo-push [repo1] [repo2]     # Push specific repositories
./unified_git_manager.sh repo-push-all                # Push all 13 selected repositories
```

**Branch Commands:**
```bash
./unified_git_manager.sh branch-list [repo]            # List branches in repository
./unified_git_manager.sh branch-create [repo] [name]   # Create new branch
./unified_git_manager.sh branch-switch [repo] [name]   # Switch to branch
./unified_git_manager.sh branch-push [repo] [name]     # Push branch to GitHub
./unified_git_manager.sh branch-merge [repo] [name]    # Merge branch into main
```

**Utility Commands:**
```bash
./unified_git_manager.sh update-tokens                 # Update GitHub authentication
```

### **2. `manage_git_repos.sh` - All Repositories Manager**
Manages ALL repositories in AI_Projects (not just the 13 selected ones).

```bash
./manage_git_repos.sh status                    # Check status of ALL repositories
./manage_git_repos.sh add                      # Add files to ALL repositories
./manage_git_repos.sh commit "Your message"    # Commit changes in ALL repositories
./manage_git_repos.sh gitignore                # Create .gitignore files
```

### **3. `setup_remote_repos.sh` - Remote Repository Manager**
Manages remote origins for all repositories.

```bash
./setup_remote_repos.sh status                 # Show remote status
./setup_remote_repos.sh add [username]        # Add remote origins
./setup_remote_repos.sh push [username]       # Push all repositories
```

### **4. `create_github_repos.sh` - Repository Creation Helper**
Provides instructions for creating GitHub repositories.

```bash
./create_github_repos.sh manual               # Show manual creation instructions
./create_github_repos.sh gh                   # Show GitHub CLI commands
./create_github_repos.sh quick                # Show quick-creation URLs
```

### **5. `quick_setup.sh` - Quick Setup**
Rapid setup for new repositories.

```bash
./quick_setup.sh [username]                   # Complete setup process
```

## 🎯 **Repository Shortcuts**

The scripts use these shortcuts for your 13 selected projects:

| Shortcut | Repository |
|----------|------------|
| `avatar` | Avatar generator |
| `chatbot` | chatbot-generator |
| `dashboard` | futuristic_log_dashboard |
| `dashboard-advanced` | futuristic_log_dashboard - advanced logging dashboard |
| `news` | News_app - news aggregation application |
| `scripts` | scripts - automation and utility scripts |
| `visual` | Visual |
| `visual-design` | Visual - visual design and graphics |
| `website` | Website |
| `website-main` | Website - main website project |
| `serverhub-backup` | ServerHub_backup - server hub backup files |
| `serverhub` | ServerHub - server management hub |
| `agentic` | Agentic_Chatbot - autonomous AI assistant system |

## 🚀 **Common Workflows**

### **Daily Development Workflow:**
```bash
# 1. Check status of all repositories
./unified_git_manager.sh repo-status-all

# 2. Create a new feature branch
./unified_git_manager.sh branch-create website-main feature/new-design

# 3. Work on your code (edit files, etc.)

# 4. Push feature branch to GitHub
./unified_git_manager.sh branch-push website-main feature/new-design

# 5. Merge feature back to main
./unified_git_manager.sh branch-merge website-main feature/new-design

# 6. Push updated main to GitHub
./unified_git_manager.sh repo-push website-main
```

### **Quick Repository Updates:**
```bash
# Push specific repositories
./unified_git_manager.sh repo-push avatar website-main

# Push all selected repositories
./unified_git_manager.sh repo-push-all
```

### **Authentication Issues:**
```bash
# Fix GitHub token issues
./unified_git_manager.sh update-tokens
```

## 📁 **Project Structure**

```
Automation - AI project automation scripts/
├── README.md                    # This file
├── unified_git_manager.sh       # Main Git tool (repository + branch operations)
├── manage_git_repos.sh          # All repositories manager
├── setup_remote_repos.sh        # Remote repository manager
├── create_github_repos.sh       # Repository creation helper
└── quick_setup.sh               # Quick setup script
```

## 🔧 **Technical Details**

- **Location**: `AI_Projects/Automation - AI project automation scripts/`
- **Scope**: All scripts automatically navigate to the parent `AI_Projects` directory
- **Dependencies**: GitHub CLI (`gh`), Git
- **Authentication**: Uses GitHub Personal Access Token

## 💡 **Tips**

1. **Always run scripts from the Automation directory**
2. **Use shortcuts for repository names** (e.g., `avatar` instead of `Avatar generator`)
3. **Check status before making changes**: `./unified_git_manager.sh repo-status-all`
4. **Use feature branches** for new development
5. **Test thoroughly** before merging to main

## 🆘 **Troubleshooting**

### **Authentication Issues:**
```bash
# Re-authenticate with GitHub
gh auth login
./unified_git_manager.sh update-tokens
```

### **Repository Not Found:**
- Check repository name spelling
- Use shortcuts (e.g., `website-main` not `Website - main website project`)
- Ensure repository exists in AI_Projects

### **Permission Denied:**
- Check GitHub token permissions
- Ensure token has `repo` scope
- Run `./unified_git_manager.sh update-tokens`

---

**Created**: September 2024  
**Purpose**: Automate Git operations for AI_Projects workspace  
**Maintainer**: Ayush's AI Assistant


