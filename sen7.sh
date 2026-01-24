#!/bin/bash

echo "========================================================================"
echo "               COMPREHENSIVE SECURITY ASSESSMENT SCAN"
echo "               Target: 192.168.1.40 (Metasploit2 VM)"
echo "========================================================================"
echo ""
echo "This scan performs a complete security assessment including:"
echo "• Port scanning & service detection"
echo "• OS fingerprinting"
echo "• Version detection"
echo "• Script scanning for vulnerabilities"
echo "• Traceroute"
echo ""

echo "[*] Starting comprehensive assessment..."
echo "    This will take several minutes..."
echo "------------------------------------------------------------------------"

# Perform aggressive scan with all features
sudo nmap -A -T4 -p- --reason 192.168.1.40

echo ""
echo "------------------------------------------------------------------------"
echo "[*] Scan Details:"
echo "    -A: Enables OS detection, version detection, script scanning, and traceroute"
echo "    -T4: Aggressive timing template"
echo "    -p-: Scans all 65535 ports"
echo "    --reason: Shows reason for port state determination"
echo "========================================================================"