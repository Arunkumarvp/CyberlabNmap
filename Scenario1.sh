#!/bin/bash

# # 1. Scenario: You are tasked with verifying whether the victim Metasploit2 
# VM is active on the network and responding to any type of ping. 
# What Nmap command would you use to check its availability? 
#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== Victim Availability Checker ===${NC}"
echo -e "Target IP: 192.168.1.40"
echo ""

# Function to display result
show_result() {
    echo ""
    echo -e "${YELLOW}┌─────────────────────────────────────┐${NC}"
    echo -e "${YELLOW}│          SCAN RESULTS               │${NC}"
    echo -e "${YELLOW}└─────────────────────────────────────┘${NC}"
}

# Method 1: Standard ICMP Ping (ECHO)
echo -e "${YELLOW}[1] Testing with ICMP Echo Ping...${NC}"
if sudo nmap -sn -PE 192.168.1.40 | grep -q "Host is up"; then
    echo -e "${GREEN}✓ ICMP Echo: RESPONDING${NC}"
    ICMP_UP=true
else
    echo -e "${RED}✗ ICMP Echo: NOT RESPONDING${NC}"
    ICMP_UP=false
fi

# Method 2: ARP Ping (Local network)
echo -e "${YELLOW}[2] Testing with ARP Ping...${NC}"
if sudo nmap -sn -PR 192.168.1.40 | grep -q "Host is up"; then
    echo -e "${GREEN}✓ ARP Ping: RESPONDING${NC}"
    ARP_UP=true
else
    echo -e "${RED}✗ ARP Ping: NOT RESPONDING${NC}"
    ARP_UP=false
fi

# Method 3: TCP SYN Ping
echo -e "${YELLOW}[3] Testing with TCP SYN Ping (port 80,443)...${NC}"
if sudo nmap -sn -PS80,443 192.168.1.40 | grep -q "Host is up"; then
    echo -e "${GREEN}✓ TCP SYN Ping: RESPONDING${NC}"
    TCP_UP=true
else
    echo -e "${RED}✗ TCP SYN Ping: NOT RESPONDING${NC}"
    TCP_UP=false
fi

# Show final summary
show_result

echo -e "${YELLOW}Final Status:${NC}"
if [ "$ICMP_UP" = true ] || [ "$ARP_UP" = true ] || [ "$TCP_UP" = true ]; then
    echo -e "${GREEN}✅ VICTIM IS ACTIVE ON NETWORK${NC}"
    echo -e "IP: 192.168.1.40 is responding to network probes"
    
    # Show which methods worked
    echo ""
    echo -e "${YELLOW}Responding to:${NC}"
    [ "$ICMP_UP" = true ] && echo -e "${GREEN}  • ICMP Echo Ping${NC}"
    [ "$ARP_UP" = true ] && echo -e "${GREEN}  • ARP Ping${NC}"
    [ "$TCP_UP" = true ] && echo -e "${GREEN}  • TCP SYN Ping${NC}"
    
else
    echo -e "${RED}❌ VICTIM IS NOT RESPONDING${NC}"
    echo -e "IP: 192.168.1.40 appears to be offline or blocking all probes"
fi

echo ""
echo -e "${YELLOW}Scan completed at: $(date)${NC}"