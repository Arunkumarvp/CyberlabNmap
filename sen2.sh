#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== Targeted Port Scanner ===${NC}"
echo -e "Target: ${BLUE}192.168.1.40${NC}"
echo -e "Ports: SSH(22), HTTP(80), HTTPS(443)"
echo ""

# Perform the scan
echo -e "${YELLOW}Scanning specified ports...${NC}"
sudo nmap -p 22,80,443 192.168.1.40 | tee /tmp/port_scan.txt

echo ""
echo -e "${YELLOW}┌──────────────────────────────────────────┐${NC}"
echo -e "${YELLOW}│          PORT STATUS SUMMARY             │${NC}"
echo -e "${YELLOW}└──────────────────────────────────────────┘${NC}"

# Check and display status for each port
echo ""

# Check port 22 (SSH)
if grep -q "22/tcp.*open" /tmp/port_scan.txt; then
    echo -e "SSH (Port 22):    ${GREEN}✅ OPEN${NC}"
    echo -e "   Status: SSH service is accessible"
else
    echo -e "SSH (Port 22):    ${RED}❌ CLOSED/FILTERED${NC}"
    echo -e "   Status: SSH service is not available"
fi

# Check port 80 (HTTP)
if grep -q "80/tcp.*open" /tmp/port_scan.txt; then
    echo -e "HTTP (Port 80):   ${GREEN}✅ OPEN${NC}"
    echo -e "   Status: Web server is running (HTTP)"
else
    echo -e "HTTP (Port 80):   ${RED}❌ CLOSED/FILTERED${NC}"
    echo -e "   Status: No HTTP web server detected"
fi

# Check port 443 (HTTPS)
if grep -q "443/tcp.*open" /tmp/port_scan.txt; then
    echo -e "HTTPS (Port 443): ${GREEN}✅ OPEN${NC}"
    echo -e "   Status: Secure web server is running (HTTPS)"
else
    echo -e "HTTPS (Port 443): ${RED}❌ CLOSED/FILTERED${NC}"
    echo -e "   Status: No HTTPS web server detected"
fi

# Count open ports
OPEN_PORTS=$(grep -c "tcp.*open" /tmp/port_scan.txt)
echo ""
echo -e "${YELLOW}Summary:${NC}"
echo -e "Total ports scanned: 3"
echo -e "Open ports found: ${GREEN}$OPEN_PORTS${NC}"

# Cleanup
rm /tmp/port_scan.txt
echo ""
echo -e "${YELLOW}Scan completed at: $(date)${NC}"