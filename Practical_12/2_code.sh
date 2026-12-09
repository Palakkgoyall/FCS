#!/bin/bash
# PRACTICAL 12 - Using the VirtualBox VM "Ubuntu-Lab"
# (Creating the VM is done through the VirtualBox GUI: name Ubuntu-Lab, Linux / Ubuntu 64-bit,
#  2048 MB RAM, VDI dynamically allocated disk of 20 GB.)
# Run the following in the Ubuntu terminal inside the VM:

pwd                                   # 1. Check the current directory
ls                                    # 2. Display files
mkdir lab                             # 3. Create a directory
cd lab                                # 4. Enter the directory
echo "Virtualization Lab" > test.txt  # 5. Create a file
cat test.txt                          # 6. Display the file
uname -a                              # 7. Check the operating system
free -h                               # 8. Check memory
