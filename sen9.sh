#!/bin/bash

echo "============================================================="
echo "           STRATEGIC SUBNET SCANNER: 192.168.0.0/16"
echo "           Scanning ENTIRE 192.168.x.x network"
echo "============================================================="
echo ""
echo "WARNING: Scanning 65,536 hosts requires careful planning!"
echo ""

echo "Select scanning strategy:"
echo "1. Quick discovery (ping sweep only)"
echo "2. Targeted scan (common subnets first)"
echo "3. Phased approach (recommended)"
echo "4. Custom subnet scan"
echo ""

read -p "Enter choice (1-4): " strategy

case $strategy in
    1)
        echo ""
        echo "[*] Strategy 1: Quick Ping Sweep"
        echo "    Fastest way to find live hosts in entire subnet"
        echo "    Command: sudo nmap -sn -PE -T4 192.168.0.0/16"
        echo ""
        read -p "Proceed? (y/n): " confirm
        if [ "$confirm" = "y" ]; then
            sudo nmap -sn -PE -T4 192.168.0.0/16
        fi
        ;;
    2)
        echo ""
        echo "[*] Strategy 2: Targeted Scan"
        echo "    Scan common /24 subnets first"
        echo ""
        # Scan common home/office subnets
        for subnet in 1 10 100 0; do
            echo "Scanning 192.168.$subnet.0/24..."
            sudo nmap -sn 192.168.$subnet.0/24 | grep "Nmap scan report" | head -5
            echo ""
        done
        ;;
    3)
        echo ""
        echo "[*] Strategy 3: Phased Approach (RECOMMENDED)"
        echo "    Step-by-step scanning to avoid network impact"
        echo ""
        
        # Phase 1: Quick ping sweep to find live subnets
        echo "[Phase 1] Finding live subnets..."
        echo "Scanning sample from each /24 subnet..."
        
        # Create a target list of representative IPs from each subnet
        echo "192.168.1.1" > /tmp/targets.txt
        echo "192.168.1.100" >> /tmp/targets.txt
        echo "192.168.10.1" >> /tmp/targets.txt
        echo "192.168.100.1" >> /tmp/targets.txt
        echo "192.168.0.1" >> /tmp/targets.txt
        echo "192.168.254.1" >> /tmp/targets.txt
        
        sudo nmap -sn -iL /tmp/targets.txt
        echo ""
        
        # Phase 2: Scan promising subnets
        echo "[Phase 2] Enter live subnet to scan (e.g., 192.168.1.0/24):"
        read subnet_to_scan
        
        if [ -n "$subnet_to_scan" ]; then
            echo "Scanning $subnet_to_scan..."
            sudo nmap -F --open $subnet_to_scan
        fi
        ;;
    4)
        echo ""
        echo "[*] Strategy 4: Custom Subnet Scan"
        echo ""
        read -p "Enter subnet (e.g., 192.168.1.0/24): " custom_subnet
        if [ -n "$custom_subnet" ]; then
            echo "Select scan type:"
            echo "1. Host discovery only"
            echo "2. Quick port scan"
            echo "3. Comprehensive scan"
            read -p "Choice: " scantype
            
            case $scantype in
                1) sudo nmap -sn $custom_subnet ;;
                2) sudo nmap -F $custom_subnet ;;
                3) sudo nmap -A $custom_subnet ;;
                *) sudo nmap $custom_subnet ;;
            esac
        fi
        ;;
    *)
        echo "Using default: Scan 192.168.1.0/24 (common home subnet)"
        sudo nmap 192.168.1.0/24
        ;;
esac

echo ""
echo "============================================================="
echo "BEST PRACTICES FOR LARGE SUBNET SCANNING:"
echo "-------------------------------------------------------------"
echo "1. Use -sn first for host discovery"
echo "2. Use -T4 or -T5 for faster scans"
echo "3. Limit ports with -F or -top-ports"
echo "4. Use -iL for target lists"
echo "5. Consider network impact and scan during off-hours"
echo "============================================================="