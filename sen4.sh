#!/bin/bash

echo "======================================================"
echo "          STEALTH SYN SCAN - Metasploit2 VM"
echo "          Target: 192.168.1.40"
echo "======================================================"
echo ""
echo "This scan uses SYN packets (half-open connections)"
echo "to avoid completing TCP handshake and remain stealthy."
echo ""

# Perform the stealth scan
echo "[*] Starting stealth SYN scan..."
echo "------------------------------------------------------"

sudo nmap -sS -T4 -Pn --min-rate 100 --scan-delay 20ms 192.168.1.40

echo ""
echo "------------------------------------------------------"
echo "[*] Scan Type: SYN Stealth Scan (-sS)"
echo "[*] Technique: Sends SYN packet, receives SYN-ACK, sends RST"
echo "[*] Handshake: Only 2/3 steps completed (half-open)"
echo "[*] Stealth Level: High (avoids full connection logs)"
echo "======================================================"