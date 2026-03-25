#!/bin/bash
# ============================================================
# Custom iptables Firewall — Kali Linux (WSL2)
# Author  : Perikala Anusha
# GitHub  : https://github.com/Anusha2819
# Portfolio: https://anusha-cybersecurity-portfolio.vercel.app
# Date    : March 2026
# ============================================================

echo ""
echo "🛡️  PERIKALA ANUSHA — FIREWALL SETUP STARTING..."
echo "=================================================="

# ── 1. DEFAULT POLICIES ──────────────────────────────────────
echo "[+] Setting default DROP policies..."
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# ── 2. LOOPBACK ──────────────────────────────────────────────
echo "[+] Allowing loopback interface..."
iptables -A INPUT -i lo -j ACCEPT

# ── 3. ESTABLISHED CONNECTIONS ───────────────────────────────
echo "[+] Allowing established/related connections..."
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# ── 4. WEB TRAFFIC ───────────────────────────────────────────
echo "[+] Allowing HTTP (80) and HTTPS (443)..."
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT

# ── 5. PORT SCAN PROTECTION ──────────────────────────────────
echo "[+] Blocking NULL and XMAS port scan techniques..."
iptables -A INPUT -p tcp --tcp-flags ALL NONE -j DROP
iptables -A INPUT -p tcp --tcp-flags ALL ALL -j DROP

# ── 6. ICMP / PING FLOOD PROTECTION ─────────────────────────
echo "[+] Rate-limiting ICMP (anti-DDoS)..."
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 1/s -j ACCEPT
iptables -A INPUT -p icmp -j DROP

# ── 7. INVALID PACKET DROP ───────────────────────────────────
echo "[+] Dropping invalid/spoofed packets..."
iptables -A INPUT -m state --state INVALID -j DROP

# ── 8. SSH BRUTE-FORCE PROTECTION ────────────────────────────
echo "[+] Enabling SSH brute-force throttling..."
iptables -A INPUT -p tcp --dport 22 -m state --state NEW -m recent --set
iptables -A INPUT -p tcp --dport 22 -m state --state NEW -m recent \
         --update --seconds 60 --hitcount 4 -j DROP

# ── 9. BLOCK DANGEROUS PORTS ─────────────────────────────────
echo "[+] Blocking high-risk legacy ports..."
iptables -A INPUT -p tcp --dport 23  -j DROP   # Telnet
iptables -A INPUT -p tcp --dport 135 -j DROP   # Windows RPC
iptables -A INPUT -p tcp --dport 445 -j DROP   # SMB / EternalBlue
iptables -A INPUT -p udp --dport 161 -j DROP   # SNMP

echo ""
echo "✅  FIREWALL ACTIVE!"
echo "=================================================="
iptables -L -v -n
echo ""
echo "🔍 Run: sudo nmap -sS 127.0.0.1 to verify"
