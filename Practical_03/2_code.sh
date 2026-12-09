#!/bin/bash
# PRACTICAL 3 - Directory-oriented commands: pwd, cd, mkdir, rmdir

# i) pwd (Print Working Directory)
pwd
# Example: if 'link_dir' points to '/var/www/html'
# cd link_dir
# pwd -L      # Output: /home/user/link_dir
# pwd -P      # Output: /var/www/html
pwd -L
pwd -P

# ii) cd (Change Directory)
cd ~        # home directory (same as plain "cd")
cd ..       # up one level to the parent directory
cd -        # toggle back to the previous directory ($OLDPWD)
cd /        # root directory
# cd -P link_dir   # follow physical path instead of symbolic link

# iii) mkdir (Make Directories)
# Creates deep subfolder structure and sets permissions to 755 (rwxr-xr-x)
mkdir -pm 755 app/build/logs/2026
mkdir -pv grandparent/parent/nested      # -v prints a message for every directory created

# iv) rmdir (Remove Empty Directories)
# Safely removes 'nested', then 'parent', then 'grandparent' if all are empty
rmdir -pv grandparent/parent/nested
