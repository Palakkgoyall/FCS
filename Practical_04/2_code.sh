#!/bin/bash
# PRACTICAL 4 - Basic and user status commands (commands and options from the practical file)

# i) User identity & session management
whoami
id
id -u
id -g
id -G
id -un                # prints the current username
who
who -H
who -b
who -a
tty
tty -s; echo $?       # silent mode: only the exit status

# ii) Privilege escalation
# su - developer      # switch user with a login shell (replace 'developer' with a real user)
# su -c "whoami" root # run a single command through su
sudo -l               # list allowed commands
sudo -v               # refresh the sudo timestamp
sudo -u root whoami   # run a command as another user
sudo -k               # invalidate cached sudo password

# iii) System telemetry & environment
uname
uname -a
uname -s
uname -r
uname -m
uptime
uptime -p
uptime -s
free
free -h
free -m
free -g
# free -s 2           # refresh every 2 seconds (Ctrl+C to stop)
hostname
hostname -i
hostname -I
hostname -f
date
date -u
date +"%Y-%m-%d %H:%M:%S"
# sudo date -s "<string>"   # set system date/time (needs root)
cal
cal -3
cal -y
cal -j

# iv) Help & navigation aids
man ls
man -k directory
man -f ls
help cd
help -d cd
help -m cd
history
history 10
# history -d <offset> # delete one entry
# history -c          # clear history

# v) Terminal control & power management
clear
clear -x
# sudo reboot         # restart the system (left commented on purpose)
# sudo reboot -f      # force immediate reboot
# sudo reboot -p      # power off instead of restarting
