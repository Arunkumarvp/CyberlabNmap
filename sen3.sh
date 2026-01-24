#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${PURPLE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${PURPLE}║     FULL TCP CONNECTION SCAN REPORT          ║${NC}"
echo -e "${PURPLE}║     Victim: 192.168.1.40 (Metasploit2 VM)    ║${NC}"
echo -e "${PURPLE}╚══════════════════════════════════════════════╝${NC}"
echo ""

# Display scan parameters
echo -e "${CYAN}[Scan Parameters]${NC}"
echo -e "Scan Type: ${YELLOW}TCP Connect Scan (-sT)${NC}"
echo -e "Port Range: ${YELLOW}All 65535 ports (-p-)${NC}"
echo -e "Target: ${GREEN}192.168.1.40${NC}"
echo ""

# Start the scan
echo -e "${YELLOW}[🚀] Starting full TCP connection scan...${NC}"
echo -e "${BLUE}This may take 2-5 minutes for all 65535 ports...${NC}"
echo ""

# Perform the scan and save results
START_TIME=$(date +%s)
sudo nmap -sT -p- --open --reason -T4 192.168.1.40 | tee /tmp/full_tcp_scan.txt
END_TIME=$(date +%s)
SCAN_DURATION=$((END_TIME - START_TIME))

echo ""
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo -e "${GREEN}               SCAN COMPLETED                   ${NC}"
echo -e "${GREEN}════════════════════════════════════════════════${NC}"
echo ""

# Extract and display open ports
OPEN_PORTS=$(grep -oP '\d+/tcp.*open' /tmp/full_tcp_scan.txt | cut -d'/' -f1 | tr '\n' ',' | sed 's/,$//')

if [ -n "$OPEN_PORTS" ]; then
    echo -e "${CYAN}✅ OPEN PORTS FOUND:${NC}"
    echo -e "${YELLOW}$OPEN_PORTS${NC}"
    echo ""
    
    # Count open ports
    PORT_COUNT=$(echo $OPEN_PORTS | tr ',' ' ' | wc -w)
    echo -e "${CYAN}📊 Statistics:${NC}"
    echo -e "Total ports scanned: ${BLUE}65535${NC}"
    echo -e "Open ports found: ${GREEN}$PORT_COUNT${NC}"
    
    # Display well-known ports
    echo ""
    echo -e "${CYAN}🔍 Well-known open ports:${NC}"
    grep -E '(22|80|443|21|23|25|53|110|139|445|3389)/tcp.*open' /tmp/full_tcp_scan.txt | while read line; do
        PORT=$(echo $line | awk '{print $1}' | cut -d'/' -f1)
        SERVICE=$(echo $line | awk '{print $3}')
        STATE=$(echo $line | grep -o "open")
        echo -e "  Port ${GREEN}$PORT${NC} ($SERVICE): ${GREEN}$STATE${NC}"
    done
else
    echo -e "${RED}❌ NO OPEN PORTS FOUND${NC}"
    echo -e "${YELLOW}All 65535 TCP ports appear to be closed or filtered${NC}"
fi

echo ""
echo -e "${CYAN}⏱️ Scan Duration:${NC} ${SCAN_DURATION} seconds"
echo -e "${CYAN}📅 Scan finished at:${NC} $(date)"
echo ""

# Save detailed report
REPORT_FILE="tcp_scan_report_$(date +%Y%m%d_%H%M%S).txt"
cp /tmp/full_tcp_scan.txt "$REPORT_FILE"
echo -e "${GREEN}📄 Full report saved to: ${YELLOW}$REPORT_FILE${NC}"

# Cleanup
rm /tmp/full_tcp_scan.txt