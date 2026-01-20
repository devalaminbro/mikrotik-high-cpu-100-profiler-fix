```rsc
# ============================================================
# Emergency Script 1: Drop Attacks via RAW Table (Low CPU)
# Author: Sheikh Alamin Santo
# Use Case: Apply when CPU is 100% due to external attacks
# ============================================================

/ip firewall raw

# 1. Drop Invalid Packets immediately (Save CPU)
add chain=prerouting action=drop connection-state=invalid comment="Drop Invalid Packets"

# 2. Drop DNS Amplification Attacks (UDP 53 from WAN)
# Replace 'ether1-WAN' with your actual WAN interface name
add chain=prerouting action=drop protocol=udp src-port=53 in-interface-list=WAN comment="Drop DNS Amplification"

# 3. Drop High-Rate ICMP (Ping Flood)
add chain=prerouting action=drop protocol=icmp limit=1,5:packet comment="Drop Ping Flood"

# 4. Block Port Scanners (Add to Blacklist)
add chain=prerouting protocol=tcp psd=21,3s,3,1 action=add-src-to-address-list address-list=Blacklist address-list-timeout=1d comment="Detect Port Scans"
add chain=prerouting src-address-list=Blacklist action=drop comment="Drop Blacklisted IPs"

# 5. Drop Bogon IPs (Private IPs coming from Internet)
add chain=prerouting src-address=127.0.0.0/8 action=drop comment="Drop Loopback"
add chain=prerouting src-address=192.168.0.0/16 in-interface-list=WAN action=drop comment="Drop Local IPs from WAN"
add chain=prerouting src-address=10.0.0.0/8 in-interface-list=WAN action=drop comment="Drop Local IPs from WAN"

/log info "Emergency RAW Rules Applied. Check CPU usage now."
