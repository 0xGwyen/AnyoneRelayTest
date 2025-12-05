#!/bin/bash
set -e

echo "=== Updating system ==="
apt update -y && apt upgrade -y
apt install -y curl wget jq ufw htop net-tools bmon nload iftop

echo "=== Installing Anyone Relay ==="
wget https://raw.githubusercontent.com/anyone-protocol/anon-install/refs/heads/main/install.sh -O /tmp/anyone_install.sh
chmod +x /tmp/anyone_install.sh
bash /tmp/anyone_install.sh

echo "=== Kernel Optimization ==="
cat >/etc/sysctl.d/99-anyone-relay.conf <<'EOF'
net.core.rmem_max = 268435456
net.core.wmem_max = 268435456
net.core.rmem_default = 67108864
net.core.wmem_default = 67108864
net.ipv4.tcp_rmem = 4096 87380 268435456
net.ipv4.tcp_wmem = 4096 65536 268435456
net.ipv4.tcp_congestion_control = bbr
net.ipv4.tcp_mtu_probing = 1
fs.file-max = 1000000
net
