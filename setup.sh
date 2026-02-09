#!/bin/bash

# Portfolio Tracker - Quick Setup Script
# This script helps you quickly deploy to GitHub Pages

echo "=========================================="
echo "  Portfolio Tracker - GitHub Setup"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}Error: Git is not installed${NC}"
    echo "Please install Git first: https://git-scm.com/downloads"
    exit 1
fi

echo -e "${GREEN}✓ Git is installed${NC}"
echo ""

# Get GitHub username
echo -e "${BLUE}Enter your GitHub username:${NC}"
read github_username

if [ -z "$github_username" ]; then
    echo -e "${RED}Error: Username cannot be empty${NC}"
    exit 1
fi

# Get repository name
echo -e "${BLUE}Enter repository name (default: portfolio-tracker):${NC}"
read repo_name
repo_name=${repo_name:-portfolio-tracker}

echo ""
echo "=========================================="
echo "Configuration:"
echo "  GitHub Username: $github_username"
echo "  Repository Name: $repo_name"
echo "=========================================="
echo ""

# Confirm
echo -e "${BLUE}Is this correct? (y/n):${NC}"
read confirm

if [ "$confirm" != "y" ]; then
    echo "Setup cancelled"
    exit 0
fi

echo ""
echo "Setting up Git repository..."

# Initialize git if not already
if [ ! -d .git ]; then
    git init
    echo -e "${GREEN}✓ Initialized Git repository${NC}"
else
    echo -e "${GREEN}✓ Git repository already exists${NC}"
fi

# Add all files
git add .
echo -e "${GREEN}✓ Added all files${NC}"

# Commit
git commit -m "Initial commit - Portfolio Tracker v1.0" 2>/dev/null
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Created initial commit${NC}"
else
    echo -e "${BLUE}ℹ Files already committed${NC}"
fi

# Rename branch to main
git branch -M main
echo -e "${GREEN}✓ Branch renamed to main${NC}"

# Add remote
git remote remove origin 2>/dev/null
git remote add origin "https://github.com/$github_username/$repo_name.git"
echo -e "${GREEN}✓ Added remote origin${NC}"

echo ""
echo "=========================================="
echo -e "${GREEN}Local setup complete!${NC}"
echo "=========================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Create repository on GitHub:"
echo "   → Visit: https://github.com/new"
echo "   → Name: $repo_name"
echo "   → Visibility: Public"
echo "   → Don't initialize with README"
echo ""
echo "2. Push to GitHub:"
echo "   → Run: git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   → Visit: https://github.com/$github_username/$repo_name/settings/pages"
echo "   → Source: main branch"
echo "   → Save"
echo ""
echo "4. Your site will be live at:"
echo "   → https://$github_username.github.io/$repo_name/"
echo ""
echo "=========================================="
echo ""
echo -e "${BLUE}Would you like to push now? (y/n):${NC}"
read push_now

if [ "$push_now" = "y" ]; then
    echo ""
    echo "Pushing to GitHub..."
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ Successfully pushed to GitHub${NC}"
        echo ""
        echo "Next: Enable GitHub Pages at:"
        echo "https://github.com/$github_username/$repo_name/settings/pages"
    else
        echo -e "${RED}Error: Failed to push${NC}"
        echo ""
        echo "Possible reasons:"
        echo "1. Repository doesn't exist on GitHub yet"
        echo "2. Authentication failed (need Personal Access Token)"
        echo "3. No internet connection"
        echo ""
        echo "Create the repository first, then run:"
        echo "git push -u origin main"
    fi
else
    echo ""
    echo "When ready to push, run:"
    echo "git push -u origin main"
fi

echo ""
echo "=========================================="
echo "For detailed help, see:"
echo "  docs/deployment-guide.md"
echo "=========================================="
