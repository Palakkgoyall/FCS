#!/bin/bash
# PRACTICAL 11 - Basic Linux operations on the Google Cloud VM "cloud-lab-vm"
# (VM creation is done in the Google Cloud Console; run these in the SSH terminal.)

pwd                                   # 1. Display current directory
ls                                    # 2. List files
mkdir cloudlab                        # 3. Create a directory
cd cloudlab                           # 4. Enter the directory
echo "Cloud Computing Lab" > test.txt # 5. Create a file
cat test.txt                          # 6. Display file contents
whoami                                # 7. Display current user
free -h                               # 8. Check memory
df -h                                 # 9. Check disk space
uname -a                              # 10. Check Linux version
