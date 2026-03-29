mkdir -p output

# save output to file and show in terminal
exec > >(tee output/server-report.txt)

echo "================================="
echo "SERVER PERFORMANCE STATS"
echo "================================="
echo "Run Time: $(date)"

echo ""
echo "Checking CPU Usage..."

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{for(i=1;i<=NF;i++){if($i ~ /id/){split($i,a," "); idle=a[1]}}} END {print 100-idle}')

printf "Total CPU Usage: %.2f %%\n" "$cpu_usage"

echo ""
echo "Checking Memory Usage..."

mem_info=$(free -m | awk 'NR==2{printf "Total:%sMB Used:%sMB Free:%sMB Usage:%.2f%%",$2,$3,$4,$3*100/$2}')

echo "$mem_info"

echo ""
echo "Checking Disk Usage..."

disk_info=$(df -h / | awk 'NR==2{print "Total:"$2,"Used:"$3,"Free:"$4,"Usage:"$5}')

echo "$disk_info"

echo ""
echo "Top 5 Processes by CPU Usage"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo ""
echo "Top 5 Processes by Memory Usage"

ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo ""
echo "System Uptime"

uptime -p

echo ""
echo "Load Average"

uptime | awk -F'load average:' '{print $2}'

echo ""
echo "OS Version"

grep PRETTY_NAME /etc/os-release | cut -d '"' -f2

echo ""
echo "Logged in Users"

who

echo ""
echo "================================="
echo "REPORT COMPLETE"
echo "================================="