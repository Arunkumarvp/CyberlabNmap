#!/bin/bash

echo "============================================================="
echo "           COMMON PORTS SCAN (1-1024)"
echo "           Target: 192.168.1.40 (Metasploit2 VM)"
echo "============================================================="
echo ""
echo "Scanning well-known ports (1-1024) for popular services:"
echo "• FTP (21), SSH (22), Telnet (23), SMTP (25)"
echo "• DNS (53), HTTP (80), HTTPS (443)"
echo "• POP3 (110), IMAP (143), SMB (139,445)"
echo ""

echo "[*] Starting common ports scan..."
echo "-------------------------------------------------------------"

# Scan ports 1-1024 with service detection
sudo nmap -p 1-1024 -sV --open --reason 192.168.1.40

echo ""
echo "-------------------------------------------------------------"
echo "[*] Scan Details:"
echo "    -p 1-1024: Scans ports 1 through 1024"
echo "    -sV: Service version detection"
echo "    --open: Shows only open ports"
echo "    --reason: Explains why port is marked open/closed"
echo ""
echo "Well-known port categories scanned:"
echo "• 1-1023: System/Well-known ports"
echo "• Requires root privileges on Unix/Linux"
echo "============================================================="