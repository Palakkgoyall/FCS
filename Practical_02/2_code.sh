#!/bin/bash
# PRACTICAL 2 - Basic Linux commands: navigation, file manipulation, viewing, whereis, whatis

# 1. Directory Creation & Navigation Setup
# Check current directory location
pwd
# Create a project directory and move into it
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

# 2. File Creation & Manipulation
# Create sample files using redirection
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
# Copy sample.txt into the docs subdirectory
cp -v sample.txt docs/sample_backup.txt
# Rename sample.txt to primary.txt using mv
mv -v sample.txt primary.txt

# 3. Viewing File Contents
# View with line numbers
cat -n primary.txt
# View system files with pagination (Press 'q' to exit less)
less /etc/passwd

# 4. Binary & Documentation Inquiry
# Locate command binary and manual page paths
whereis ls
# Print single-line manual descriptions
whatis cat
whatis less

# 5. Safe Directory Cleanup
# Move back to home directory
cd ~
# Interactively remove the lab directory and contents
rm -r -i ~/linux_lab

# ---- Examples from the command reference ----
# ls -lah /var/log
# cp -ri my_folder/ /backup/my_folder/
# mv -v old_name.txt new_name.txt
# cat -n config.conf
# whereis -b gcc
# whatis cp mv rm
