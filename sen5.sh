#!/bin/bash

echo "==============================================================="
echo "           SERVICE VERSION DETECTION SCAN"
echo "           Target: 192.168.1.40 (Metasploit2 VM)"
echo "==============================================================="
echo ""
echo "This scan identifies service names and versions on open ports."
echo ""

# First, let's discover open ports
echo "[*] Phase 1: Discovering open ports..."
OPEN_PORTS=$(sudo nmap -F --open 192.168.1.40 2>/dev/null | grep '/tcp' | awk '{print $1}' | cut -d'/' -f1 | tr '\n' ',' | sed 's/,$//')

if [ -z "$OPEN_PORTS" ]; then
    echo "[!] No open TCP ports found. Trying default scan..."
    OPEN_PORTS="22,80,443,21,25,53,139,445,3306,5432"
fi

echo "[*] Open ports detected: $OPEN_PORTS"
echo ""

# Perform version detection
echo "[*] Phase 2: Service version detection in progress..."
echo "---------------------------------------------------------------"

sudo nmap -sV -p $OPEN_PORTS --version-intensity 9 192.168.1.40

echo ""
echo "---------------------------------------------------------------"
echo "[*] Scan Details:"
echo "    -sV: Service/version detection"
echo "    --version-intensity 9: Most thorough probing (0-9 scale)"
echo "    Target: Ports $OPEN_PORTS"
echo "==============================================================="