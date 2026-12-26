#!/usr/bin/env bash


#this is a simple morning brief program 
echo "=== Good morning, $USER ==="
echo "Date: $(date '+%A, %B %d')"
echo ""
# read the disk space 
echo "--- Disk Space ---"
df -h / | awk 'NR==2 {print "Used: "$3" / "$2" ("$5")"}'
echo ""
echo "--- Weather ---"
# weather for each city depends on you
curl -s "wttr.in/Bangkok?format=3"
