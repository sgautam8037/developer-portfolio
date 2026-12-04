
#!/bin/bash

# System Information Report

echo "=============================================="
echo "        SYSTEM INFORMATION REPORT"
echo "=============================================="
echo "Name       : Gautam Singh"
echo "Roll Number: 2601010123
echo "Date       : 4th DECEMBER 2026
echo "----------------------------------------------"

echo ""
echo "CPU INFORMATION"
echo "----------------------------------------------"
echo "CPU Model:"
lscpu | awk -F: '/Model name/ {print $2; exit}'

echo "Number of CPU Cores:"
lscpu | awk -F: '
/Core\(s\) per socket/ {cores=$2}
/Socket\(s\)/ {sockets=$2}
END {
    gsub(/ /, "", cores)
    gsub(/ /, "", sockets)
    print cores * sockets
}'

echo ""
echo "MEMORY INFORMATION"
echo "----------------------------------------------"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory : " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "----------------------------------------------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "=============================================="
echo "Report generated successfully."
echo "=============================================="
