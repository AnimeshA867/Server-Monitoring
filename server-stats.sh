#!/bin/bash

echo "Server Performance Stats"
echo "------------------------"


#CPU Usage


top -bn1 | grep -i "%Cpu(s): " | awk -F',' '{for(i=1;i<=NF;i++) if($i ~ /id/) {split($i,a," "); print "CPU Usage: " a[1] "%"}}' 
echo

#Memory Usage

free -m | awk 'NR==2{printf "Memory Usage: %.2f%%\n" ,($3/$2)*100}'

#Memory Idle
free -m | awk 'NR==2{printf "Memory Free: %.2f%%\n" , ($4/$2)*100}'
echo

#Disk Usage and Idle

#Disk Usage

df -BG "/" | awk 'NR==2{printf "Total: %sG\nFree: %s (%.2f%%)\nUsed: %s (%.2f%%)", $3+$4 , $4 , $4/($4+$3) * 100 , $3, $3/($3+$4)*100  }'

echo 
echo
echo "Top 5 Memory Usage"
ps aux --sort -%mem | head -n 6 | awk 'NR>1{printf "User: %s\t CPU Usage: %.2f%%\t Memory Usage : %.2f%%\t Command: %s\n", $1, $3, $4, $11}'
echo 
echo

echo "Top 5 CPU Usage"

ps aux --sort -%cpu | head -n 6 | awk 'NR>1{printf "User: %s\t CPU Usage: %.2f%%\t Memory Usage : %.2f%%\t Command: %s\n", $1, $3, $4, $11}'