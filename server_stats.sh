#! /bin/bash

# CPU usage infos
echo "CPU-Auslastung: "$((100 - $(vmstat 1 2 | tail -1 | awk '{ print $15 }')))"%"

# Total memory usage (free and used in %)
echo "Gesamter Speicherverbrauch"
echo "Genutzter Arbeitsspeicher: "$(free | sed -n '2p' | awk '{ print ($3/$2)*100 }')"%"
echo "Unbelegter Arbeitsspeicher: "$(free | sed -n '2p' | awk '{ print ($4/$2)*100 }')"%"

# Total disk usage (free and used in %)
echo "Gesamter Festplatten-Speicher Verbrauch"
echo "Genutzter Fetsplattenspeicher: "$(df -h / | sed -n '2p' | awk '{ print $5 }')
echo "Unbelegter Festplattenspeicher: "$((100 - $(df -h / | sed -n '2p' | awk '{ print $5 }' | tr -d '%')))"%"

# Top 5 processes by cpu usage
echo "Top 5 Prozesse, die am meisten die CPU verbrauchen:"
ps -eo pid,%cpu,comm --sort=-%cpu

# Top 5 processes by mem usage
echo "Top 5 Prozesse, die am meisten die Memory verbrauchen:"
ps -eo pid,%mem,comm --sort=-%mem
