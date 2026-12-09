#!/bin/bash
# PRACTICAL 8 - Basic Linux command-line operations

# 1. Environment Navigation & Inspection
# Print absolute path of current working directory
pwd
# List contents in current directory (standard view)
ls
# List detailed information including permissions, file sizes, and modification dates
ls -l
# List all files including hidden files (starting with .)
ls -la
# Change directory to the system temporary directory, then return to home
cd /tmp
pwd
cd ~

# 2. Directory & File Creation
# Create a project folder structure
mkdir -p ~/cli_lab/notes ~/cli_lab/data
# Change into the project directory
cd ~/cli_lab
# Create empty text files using 'touch'
touch notes/day1.txt notes/day2.txt data/dataset1.csv
# Verify structure creation
ls -R

# 3. File Copying, Moving, and Renaming
# Add text content to a file using redirection
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
# Copy a file to create a backup copy
cp notes/day1.txt notes/day1_backup.txt
# Move a file to another directory
mv notes/day1_backup.txt data/
# Rename a file using 'mv'
mv notes/day2.txt notes/day2_archived.txt
# Verify operations
ls -l notes data

# 4. Viewing File Contents
# Display entire file contents directly to standard output
cat notes/day1.txt
# Concatenate and view multiple files with line numbers
cat -n notes/day1.txt notes/day2_archived.txt
# View a long system file interactively (Press 'q' to quit less)
less /etc/services
# View the first 5 lines of a system file
head -n 5 /etc/passwd
# View the last 5 lines of a system file
tail -n 5 /etc/passwd

# 5. Obtaining Command Assistance & Documentation
# View single-line summary description of a command
whatis cp
whatis ls
# View short help summary option for built-in/gnu utilities
cp --help
# Open full manual page for a command (Press 'q' to exit manual view)
man mkdir
# Search manual database for a keyword
man -k "directory"

# 6. Directory & File Removal (Safe Cleanup)
# Navigate back to home directory
cd ~
# Interactively remove files inside data/
rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
# Remove empty directories
rmdir ~/cli_lab/data
# Recursively remove the remaining lab directory and contents with confirmation
rm -r -i ~/cli_lab
