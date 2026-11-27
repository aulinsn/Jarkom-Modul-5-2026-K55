#!/bin/bash
# SOAL 10: Perbaikan Sabotase NAT di Misato dan Gendou

# misato
# iptables -t nat -D POSTROUTING -s 10.91.4.64/29 ! -d 10.91.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1

# gendou
# iptables -t nat -D POSTROUTING -s 10.91.4.64/29 -o eth0 -j RETURN

HN=$(hostname)
if [ "$HN" = "Misato" ]; then
    iptables -t nat -D POSTROUTING -s 10.91.4.64/29 ! -d 10.91.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1
elif [ "$HN" = "Gendou" ]; then
    iptables -t nat -D POSTROUTING -s 10.91.4.64/29 -o eth0 -j RETURN
else
    echo "Jalankan script ini di node Misato atau Gendou."
fi
