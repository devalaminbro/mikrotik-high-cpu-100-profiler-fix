# ============================================================
# Emergency Script 2: Optimize Connection Tracking & Services
# Author: Sheikh Alamin Santo
# Use Case: Reduce RAM/CPU load by clearing old sessions
# ============================================================

# --- 1. Tune Connection Tracking ---
# Reduce timeouts so dead connections don't eat RAM
/ip firewall connection tracking
set enabled=yes 
set tcp-established-timeout=1h 
set tcp-syn-sent-timeout=30s 
set tcp-time-wait-timeout=30s 
set udp-stream-timeout=2m 
set udp-timeout=10s

# --- 2. Disable Heavy/Unused Services ---
# These services often get brute-forced, causing high CPU
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes

# Only keep WinBox and SSH enabled (Best Practice)
set ssh port=2222 disabled=no
set winbox port=8291 disabled=no

# --- 3. Disable Neighbor Discovery on WAN ---
# Prevents the router from broadcasting itself to the ISP network
/ip neighbor discovery-settings
set discover-interface-list=LAN

/log info "Router Optimization Complete. Unused services disabled."
