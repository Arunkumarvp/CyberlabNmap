#!/bin/bash

echo "======================================================="
echo "           OPERATING SYSTEM DETECTION SCAN"
echo "           Target: 192.168.1.40 (Metasploit2 VM)"
echo "======================================================="
echo ""
echo "This scan uses TCP/IP stack fingerprinting to identify the OS."
echo ""

echo "[*] Starting OS detection scan..."
echo "-------------------------------------------------------"

# Perform OS detection with increased verbosity
sudo nmap -O -v --osscan-guess 192.168.1.40

echo ""
echo "-------------------------------------------------------"
echo "[*] Scan Details:"
echo "    -O: OS detection using TCP/IP stack fingerprinting"
echo "    --osscan-guess: Makes guesses when exact match isn't found"
echo "    -v: Verbose output to show detection process"
echo "======================================================="