#!/bin/bash
# SOAL 4: Konfigurasi NAT Masquerade & DNS

# Gendou
apt update && apt install -y iptables
iptables -t nat -A POSTROUTING -s 10.91.0.0/16 -o eth0 -j MASQUERADE

#semua router
echo "nameserver 8.8.8.8" > /etc/resolv.conf


