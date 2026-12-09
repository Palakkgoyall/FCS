#!/bin/bash
# PRACTICAL 7 - Version control with Git: init, add, commit, log

# ---- Installing Git ----
# Linux (Ubuntu / Debian)
sudo apt update
sudo apt install git -y
# Linux (Fedora / RHEL)
# sudo dnf install git -y
# macOS
# brew install git
git --version

# ---- Initial one-time configuration ----
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
# Verify configuration settings
git config --list

# ---- 1. Repository Initialization ----
mkdir ~/git_demo
cd ~/git_demo
git init

# ---- 2. Creating and inspecting untracked files ----
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# ---- 3. Staging changes ----
git add README.md
git add .
git status

# ---- 4. Committing staged changes ----
git commit -m "Initial commit: Add README.md and app.js"
git status

# ---- 5. Modifying files and reviewing differences ----
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# ---- 6. Viewing commit history ----
git log
git log --oneline
git log --stat
