#!/bin/bash
# PRACTICAL 9 - GitHub: synchronising local and remote repositories
# Replace YOUR_USERNAME with your own GitHub username.
# (Create an EMPTY repository named github-sync-demo on github.com first.)

# ---- Create and link the local repository ----
# Create and move into project workspace
mkdir ~/github-sync-demo
cd ~/github-sync-demo
# Initialize local Git repository
git init
# Create initial sample files
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
# Stage and commit
git add .
git commit -m "feat: Initial project setup"
# Ensure current branch is named 'main'
git branch -M main
# Add the remote repository alias named 'origin'
git remote add origin https://github.com/YOUR_USERNAME/github-sync-demo.git
# Verify remote connection details
git remote -v

# ---- Push local commits to GitHub ----
# (If asked for a password over HTTPS, paste your Personal Access Token)
git push -u origin main

# ---- Clone the remote repository (simulates a second machine) ----
cd ~
git clone https://github.com/YOUR_USERNAME/github-sync-demo.git cloned_project
cd ~/cloned_project
# Verify commit history matches original project
git log --oneline

# ---- Make changes in the cloned copy and push ----
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# ---- Pull the updates into the primary workspace ----
cd ~/github-sync-demo
# Fetch and merge remote changes in a single command
git pull origin main
# Inspect README.md to verify new contents arrived
cat README.md
# Verify local log updated smoothly
git log --oneline

# ---- Other commands from the reference table ----
# git fetch origin
