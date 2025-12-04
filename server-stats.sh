Echo "CPU Performance Stats:"
echo "-----------------------"
echo "N cpu | user | nice | system | idle | iowait | irq | softirq"
grep "cpu " /proc/stat | head -1 | awk '{print $1, $2, $3, $4, $5, $6, $7, $8}'
for i in $(seq 1 $(nproc)); do
    grep "cpu$i " /proc/stat | awk '{print ($1, $2, $3, $4, $5, $6, $7, $8)}'
done
grep "cpu " /proc/stat | head -1 | awk '{print $4*100/($2+$3+$4)}' | xargs -I{} echo "Overall CPU Idle Percentage: {}%"