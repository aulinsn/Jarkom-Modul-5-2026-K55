cat > gendo.sh <<'SCRIPT'
#!/bin/bash
# gendo.sh - konfigurasi Gendou (soal 2 sampai 5)

# Soal 2: DHCP eth0, IP interface, forwarding
ip link set eth0 up
/gns3/bin/busybox udhcpc -i eth0 -n -q -s /gns3/bin/udhcpc
echo "nameserver 8.8.8.8" > /etc/resolv.conf

while read addr dev; do
    ip addr replace $addr dev $dev
    ip link set $dev up
done <<'IFACES'
10.91.4.105/30 eth1
10.91.4.109/30 eth2
10.91.4.113/30 eth3
10.91.4.117/30 eth4
10.91.4.121/30 eth5
10.91.4.125/30 eth6
10.91.4.129/30 eth7
10.91.4.133/30 eth8
IFACES

sysctl -w net.ipv4.ip_forward=1

# Soal 3: routing statis
GW=$(ip route show default dev eth0 | awk 'NR==1{print $3}')
ip route replace default via ${GW:-192.168.122.1} dev eth0

while read net via; do
    ip route replace $net via $via
done <<'ROUTES'
10.91.0.0/23 10.91.4.110
10.91.3.0/25 10.91.4.110
10.91.4.0/27 10.91.4.110
10.91.4.32/28 10.91.4.110
10.91.4.136/29 10.91.4.110
10.91.4.144/30 10.91.4.110
10.91.2.0/24 10.91.4.114
10.91.3.224/27 10.91.4.114
10.91.4.148/30 10.91.4.114
10.91.3.128/26 10.91.4.118
10.91.4.48/29 10.91.4.118
10.91.4.96/30 10.91.4.118
10.91.4.152/29 10.91.4.118
10.91.4.100/30 10.91.4.122
10.91.4.64/29 10.91.4.126
10.91.4.80/28 10.91.4.130
10.91.4.160/30 10.91.4.130
10.91.3.192/27 10.91.4.134
10.91.4.56/29 10.91.4.134
10.91.4.72/29 10.91.4.134
10.91.4.164/30 10.91.4.134
10.91.4.168/30 10.91.4.134
ROUTES

# Soal 4: NAT 
command -v iptables >/dev/null || { apt update && apt install -y iptables; }
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 10.91.0.0/16 -o eth0 -j MASQUERADE

# Soal 5: firewall
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F

# INPUT: loopback, balasan, DHCP dari NAT1, jaringan internal ke Gendou
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT -s 10.91.0.0/16 ! -i eth0 -j ACCEPT

# FORWARD: balasan, internal ke internet, antar-LAN
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.91.0.0/16 ! -i eth0 -o eth0 -j ACCEPT
iptables -A FORWARD -s 10.91.0.0/16 -d 10.91.0.0/16 ! -i eth0 -j ACCEPT

# Policy DROP dipasang paling akhir
iptables -P INPUT DROP
iptables -P FORWARD DROP
SCRIPT
chmod +x gendo.sh
./gendo.sh