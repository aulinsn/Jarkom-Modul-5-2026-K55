#!/bin/bash
# SOAL 6: Fungsi Helper Konfigurasi IP Statis Permanen untuk Host

setip(){
    ip addr flush dev eth0; ip link set eth0 up
    ip addr add $1/$2 dev eth0; ip route replace default via $3
    echo "nameserver 8.8.8.8" > /etc/resolv.conf
    command -v ifup >/dev/null || { apt update && apt install -y ifupdown; }
    cat > /etc/network/interfaces <<EOF
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address $1
    netmask $4
    gateway $3
    up echo nameserver 8.8.8.8 > /etc/resolv.conf
EOF
    ip addr flush dev eth0
    mkdir -p /run/network
    ifdown eth0 2>/dev/null; ifup eth0
    ip -br a; ip route
}

# Jalankan fungsi sesuai parameter jika dipanggil langsung via argumen CLI
if [ "$#" -eq 4 ]; then
    setip "$1" "$2" "$3" "$4"
fi
