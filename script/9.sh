#!/bin/bash
# SOAL 9: Perbaikan Sabotase Routing & Policy Rule di Shigeru

sysctl -w net.ipv4.ip_forward=1
ip rule del iif eth1 lookup 100 priority 90
ip route del blackhole 10.91.4.72/29
ip route replace default via 10.91.4.129 dev eth0
ip route flush table 100
