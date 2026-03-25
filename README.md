# iptables-firewall-kali-Linux
Custom multi-layered iptables firewall built on Kali Linux (WSL2) — verified with Nmap
# 🛡️ Custom iptables Firewall — Kali Linux (WSL2)

**Author:** Perikala Anusha  
**Portfolio:** [anusha-cybersecurity-portfolio.vercel.app](https://anusha-cybersecurity-portfolio.vercel.app)  
**LinkedIn:** [linkedin.com/in/perikala-anusha-76b214316](https://linkedin.com/in/perikala-anusha-76b214316)  
**Date:** March 2026

---

## 📌 Project Overview

A multi-layered stateful firewall built from scratch using Linux `iptables`
on Kali Linux (WSL2). Designed, deployed, and verified using Nmap.

---

## 🔐 Protection Layers

| Layer | Rule | Purpose |
|-------|------|---------|
| 1 | Default DROP | Block all unsolicited inbound traffic |
| 2 | Loopback ACCEPT | Allow local system communication |
| 3 | ESTABLISHED/RELATED | Allow replies to outbound connections |
| 4 | Port 80/443 | Allow HTTP/HTTPS web traffic |
| 5 | TCP flag rules | Block NULL & XMAS port scan techniques |
| 6 | ICMP rate limit | Prevent ping flood / DDoS attacks |
| 7 | INVALID DROP | Block malformed/spoofed packets |
| 8 | SSH throttle | Max 3 login attempts per 60 seconds |
| 9 | Port 23/135/445 | Block Telnet, RPC, SMB (EternalBlue) |

---

## 🚀 How to Run
```bash
# Clone the repo
git clone https://github.com/Anusha2819/iptables-firewall-kali-linux

# Make executable
chmod +x my_firewall.sh

# Run as root
sudo bash my_firewall.sh
```

## ✅ Verify It Works
```bash
sudo nmap -sS 127.0.0.1
# Expected: All 1000 scanned ports closed/filtered
```

---

## 🛠️ Tools Used
- Kali Linux (WSL2)
- iptables
- Nmap
- Bash scripting
- netfilter-persistent

---

## 📊 Result
> ✅ Nmap verified: **1000/1000 ports closed/filtered — zero open attack surface**
```

---

## 📸 Step 4 — Upload Screenshots

- Click **"Add file"** → **"Upload files"**
- Upload your 4 terminal screenshots
- Name them: `screenshot-01-rules.png`, `screenshot-02-chains.png`, `screenshot-03-nmap.png`, `screenshot-04-saved.png`
- Commit!

---

## ✅ Final Result

Your repo will look like:
```
iptables-firewall-kali-linux/
├── README.md
├── my_firewall.sh
└── screenshots/
    ├── screenshot-01-rules.png
    ├── screenshot-02-chains.png
    ├── screenshot-03-nmap.png
    └── screenshot-04-saved.png
