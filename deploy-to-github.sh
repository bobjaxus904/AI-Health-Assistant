#!/bin/bash

# Deploy to GitHub Script
# This script helps you push your AI Functional Medicine Doctor app to GitHub

echo "🚀 AI Functional Medicine Doctor - GitHub Deployment Script"
echo "============================================================"
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Error: Not a git repository. Initializing..."
    git init
    git add .
    git commit -m "Initial commit"
fi

# Prompt for GitHub repository URL
echo "📝 Please enter your GitHub repository URL:"
echo "   Example: https://github.com/username/ai-medicine-doctor.git"
read -p "Repository URL: " REPO_URL

if [ -z "$REPO_URL" ]; then
    echo "❌ Error: Repository URL cannot be empty"
    exit 1
fi

# Check if origin already exists
if git remote | grep -q "^origin$"; then
    echo "⚠️  Remote 'origin' already exists. Removing..."
    git remote remove origin
fi

# Add the new remote
echo "🔗 Adding GitHub remote..."
git remote add origin "$REPO_URL"

# Show current status
echo ""
echo "📊 Git Status:"
git status --short

# Ask to commit changes
echo ""
read -p "📦 Do you want to commit all changes? (y/n): " COMMIT

if [ "$COMMIT" = "y" ] || [ "$COMMIT" = "Y" ]; then
    git add .
    read -p "📝 Enter commit message (or press Enter for default): " COMMIT_MSG
    
    if [ -z "$COMMIT_MSG" ]; then
        COMMIT_MSG="Prepare for Vercel deployment"
    fi
    
    git commit -m "$COMMIT_MSG"
    echo "✅ Changes committed!"
fi

# Confirm push
echo ""
echo "🚀 Ready to push to GitHub!"
echo "   Remote: $REPO_URL"
echo "   Branch: main"
echo ""
read -p "Continue with push? (y/n): " PUSH

if [ "$PUSH" = "y" ] || [ "$PUSH" = "Y" ]; then
    git branch -M main
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ Successfully pushed to GitHub!"
        echo ""
        echo "📋 Next Steps:"
        echo "   1. Go to https://vercel.com/dashboard"
        echo "   2. Click 'Add New Project'"
        echo "   3. Import your GitHub repository"
        echo "   4. Add environment variables from .env.example"
        echo "   5. Deploy!"
        echo ""
        echo "📖 See DEPLOY.md for detailed instructions"
    else
        echo ""
        echo "❌ Push failed. Please check your credentials and try again."
        echo "   You may need to use a Personal Access Token instead of password."
        echo "   Generate one at: https://github.com/settings/tokens"
    fi
else
    echo "❌ Push cancelled"
fi

echo ""
echo "Done! 🎉"
