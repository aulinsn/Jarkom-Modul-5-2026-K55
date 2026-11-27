#!/bin/bash
# SOAL 2: Konfigurasi IP Interface Router & IP Forwarding

# Yui
ip addr add 10.91.4.110/30 dev eth0; ip link set eth0 up
ip addr add 10.91.3.1/25 dev eth1; ip link set eth1 up
ip addr add 10.91.4.137/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.141/30 dev eth3; ip link set eth3 up
ip addr add 10.91.4.145/30 dev eth4; ip link set eth4 up
sysctl -w net.ipv4.ip_forward=1
ip -br a

#Hikari
ip addr add 10.91.4.114/30 dev eth0; ip link set eth0 up
ip addr add 10.91.2.1/24 dev eth1; ip link set eth1 up
ip addr add 10.91.4.149/30 dev eth2; ip link set eth2 up
sysctl -w net.ipv4.ip_forward=1

#Asuka
ip addr add 10.91.4.118/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.97/30 dev eth1; ip link set eth1 up
ip addr add 10.91.4.153/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.157/30 dev eth3; ip link set eth3 up
sysctl -w net.ipv4.ip_forward=1

#Shigeru
ip addr add 10.91.4.130/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.81/29 dev eth1; ip link set eth1 up
ip addr add 10.91.4.161/30 dev eth2; ip link set eth2 up
sysctl -w net.ipv4.ip_forward=1

#Fuyutsuki
ip addr add 10.91.4.134/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.57/29 dev eth1; ip link set eth1 up
ip addr add 10.91.4.165/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.169/30 dev eth3; ip link set eth3 up
sysctl -w net.ipv4.ip_forward=1

#Kaji
ip addr add 10.91.4.122/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.101/30 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Misato
ip addr add 10.91.4.126/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.65/29 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Mari
ip addr add 10.91.4.138/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.33/28 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Rei
ip addr add 10.91.4.142/30 dev eth0; ip link set eth0 up
ip addr add 10.91.0.1/23 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Shinji
ip addr add 10.91.4.146/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.1/27 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Kaworu
ip addr add 10.91.4.150/30 dev eth0; ip link set eth0 up
ip addr add 10.91.3.225/27 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Kensuke
ip addr add 10.91.4.154/30 dev eth0; ip link set eth0 up
ip addr add 10.91.3.129/26 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Ritsuko
ip addr add 10.91.4.158/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.49/29 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Makoto
ip addr add 10.91.4.162/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.89/29 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Maya
ip addr add 10.91.4.166/30 dev eth0; ip link set eth0 up
ip addr add 10.91.3.193/27 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

#Toji
ip addr add 10.91.4.170/30 dev eth0; ip link set eth0 up
ip addr add 10.91.4.73/29 dev eth1; ip link set eth1 up
sysctl -w net.ipv4.ip_forward=1

# Gendou
/gns3/bin/busybox udhcpc -i eth0 -n -q -s /gns3/bin/udhcpc
echo "nameserver 8.8.8.8" > /etc/resolv.conf
ip addr add 10.91.4.105/30 dev eth1; ip link set eth1 up
ip addr add 10.91.4.109/30 dev eth2; ip link set eth2 up
ip addr add 10.91.4.113/30 dev eth3; ip link set eth3 up
ip addr add 10.91.4.117/30 dev eth4; ip link set eth4 up
ip addr add 10.91.4.121/30 dev eth5; ip link set eth5 up
ip addr add 10.91.4.125/30 dev eth6; ip link set eth6 up
ip addr add 10.91.4.129/30 dev eth7; ip link set eth7 up
ip addr add 10.91.4.133/30 dev eth8; ip link set eth8 up
sysctl -w net.ipv4.ip_forward=1
ip -br a

#Tes ping
#Gendou
bash
ping -c 2 -W 2 10.91.4.110
ping -c 2 -W 2 10.91.4.114
ping -c 2 -W 2 10.91.4.118
ping -c 2 -W 2 10.91.4.122
ping -c 2 -W 2 10.91.4.126
ping -c 2 -W 2 10.91.4.130
ping -c 2 -W 2 10.91.4.134

#Yui
bash
ping -c 2 -W 2 10.91.4.109
ping -c 2 -W 2 10.91.4.138
ping -c 2 -W 2 10.91.4.142
ping -c 2 -W 2 10.91.4.146

#Hikari
bash
ping -c 2 -W 2 10.91.4.113
ping -c 2 -W 2 10.91.4.150

#Asuka
bash
ping -c 2 -W 2 10.91.4.117
ping -c 2 -W 2 10.91.4.154
ping -c 2 -W 2 10.91.4.158

#Shigeru
bash
ping -c 2 -W 2 10.91.4.129
ping -c 2 -W 2 10.91.4.162

#Fuyutsuki
bash
ping -c 2 -W 2 10.91.4.133
ping -c 2 -W 2 10.91.4.166
ping -c 2 -W 2 10.91.4.170