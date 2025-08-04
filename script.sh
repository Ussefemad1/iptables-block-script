#! /bin/bash
read -p "Enter domain name: " domain
ip=$(host "$domain" | awk '/has address/ { print $4; exit }')
echo "Resolved IP: $ip"
read -p "Enter action (ACCEPT or DROP): " action
sudo iptables -A INPUT -p tcp -d "$ip" -j "$action"
echo "iptables rule applied: $action traffic to $ip" 
