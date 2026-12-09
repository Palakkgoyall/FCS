#!/bin/bash
# PRACTICAL 13 - System performance monitoring

# Step 2: CPU and running processes (press q to exit)
top

# Step 3: htop (press F10 to exit). Install first if it is missing:
sudo apt update
sudo apt install htop
htop

# Step 4: vmstat
vmstat
vmstat 2          # continuous monitoring every 2 seconds (Ctrl + C to stop)

# Step 5: iostat. Install the sysstat package first if it is missing:
sudo apt install sysstat
iostat
iostat 2          # continuous monitoring (Ctrl + C to stop)

# Step 6: memory and swap
free -h
