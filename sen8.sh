#!/bin/bash

echo "============================================================="
echo "           NETWORK RANGE SCAN: 192.168.1.1-10"
echo "           Scanning first 10 IPs in subnet"
echo "============================================================="
echo ""
echo "This scan will identify live hosts and their open ports"
echo "across the specified IP range."
echo ""

echo "[*] Starting network range scan..."
echo "-------------------------------------------------------------"

# Perform range scan with ping and port scan
sudo nmap 192.168.1.1-10 -sn --open -T4

echo ""
echo "-------------------------------------------------------------"
echo "[*] Scan Details:"
echo "    Target Range: 192.168.1.1 to 192.168.1.10"
echo "    Command: nmap 192.168.1.1-10"
echo "    -sn: Ping scan only (host discovery)"
echo "    --open: Show only hosts with open ports"
echo "    -T4: Aggressive timing"
echo "============================================================="