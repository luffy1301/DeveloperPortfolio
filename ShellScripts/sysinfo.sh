#!/bin/bash

#Author: Harsh Singh
# Purpose: Display system informaton report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Harshn Singh"
echo "Roll Number: 2601730295"
echo "Date: $(date)"

echo ""
echo "----- CPU INFORMATION -----"
lscpu | grep -E 'Model name|CPU\(s\)'

echo ""
echo "----- MEMORY INFORMATION -----"
free -h | awk 'NR==1 || NR==2 {print}'

echo ""
echo "----- TOP 3 CPU PROCESS -----"
ps aux --sort=%cpu | head -4

echo ""
echo "Report generated successfully."

