#!/bin/bash
# Prints a short system report
echo "===== SYSTEM REPORT ====="
echo "User: $(whoami)"
echo "Date: $(date)"
echo "Current directory: $(pwd)"
echo "Operating system:"
uname -s
echo "Kernel:"
uname -r
echo "========================"
