# 🚑 MikroTik High CPU (100%) Fix & Optimization Toolkit

![Platform](https://img.shields.io/badge/Platform-MikroTik%20RouterOS-red)
![Type](https://img.shields.io/badge/Type-Troubleshooting-orange)
![Severity](https://img.shields.io/badge/Severity-Critical%20Emergency-darkred)

## 🆘 The Problem
Your MikroTik router is unresponsive. CPU usage is hitting **100%**. WinBox keeps disconnecting. Customers are complaining about packet loss.

Common causes:
1.  **DDoS / DoS Attack:** Thousands of connection attempts overloading the CPU.
2.  **Connection Tracking:** The router is trying to track too many connections (Session Table Overflow).
3.  **DNS Recursion:** Hackers are using your router for DNS Amplification attacks.

## 🛠️ The Solution (Emergency Kit)
This repository contains scripts to stabilize the router immediately.

### 📁 Files in this Repo:
- **`1_block_attacks_raw.rsc`**: Moves dropping rules to the **RAW Table** (Bypasses Connection Tracking = Low CPU usage).
- **`2_optimize_settings.rsc`**: Reduces TCP/UDP timeouts so the router forgets old connections faster.
- **`3_close_backdoors.rsc`**: Disables unused services (FTP, Telnet, WWW) that consume resources.

## 🚀 How to Apply (Step-by-Step)

### Step 1: Diagnosis
Open Terminal and run:
```bash
/tool profile

If firewall or networking is using high CPU, apply Script 1. If dns is using high CPU, disable "Allow Remote Requests" in DNS settings.

Step 2: Apply the "Raw" Filter (The Magic Pill)
Upload and import 1_block_attacks_raw.rsc.

Why Raw? Standard firewall rules use CPU to check "Connection State". Raw rules drop packets before the router even looks at the state, saving up to 80% CPU during attacks.

Step 3: Optimize Connection Tracking
Import 2_optimize_settings.rsc. This reduces the time the router keeps dead connections in memory, freeing up RAM and CPU.

Author: Sheikh Alamin Santo
Network Reliability Engineer (NRE)
