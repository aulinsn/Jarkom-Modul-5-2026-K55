#!/bin/bash
# SOAL 3: Konfigurasi Static Routing & Summarization CIDR

#Gendou
ip route replace default via 192.168.122.1
ip route add 10.91.0.0/23 via 10.91.4.110
ip route add 10.91.3.0/25 via 10.91.4.110
ip route add 10.91.4.0/27 via 10.91.4.110
ip route add 10.91.4.32/28 via 10.91.4.110
ip route add 10.91.4.136/29 via 10.91.4.110
ip route add 10.91.4.144/30 via 10.91.4.110
ip route add 10.91.2.0/24 via 10.91.4.114
ip route add 10.91.3.224/27 via 10.91.4.114
ip route add 10.91.4.148/30 via 10.91.4.114
ip route add 10.91.3.128/26 via 10.91.4.118
ip route add 10.91.4.48/29 via 10.91.4.118
ip route add 10.91.4.96/30 via 10.91.4.118
ip route add 10.91.4.152/29 via 10.91.4.118
ip route add 10.91.4.100/30 via 10.91.4.122
ip route add 10.91.4.64/29 via 10.91.4.126
ip route add 10.91.4.80/28 via 10.91.4.130
ip route add 10.91.4.160/30 via 10.91.4.130
ip route add 10.91.3.192/27 via 10.91.4.134
ip route add 10.91.4.56/29 via 10.91.4.134
ip route add 10.91.4.72/29 via 10.91.4.134
ip route add 10.91.4.164/30 via 10.91.4.134
ip route add 10.91.4.168/30 via 10.91.4.134

# Yui
ip route add default via 10.91.4.109
ip route add 10.91.4.32/28 via 10.91.4.138
ip route add 10.91.0.0/23 via 10.91.4.142
ip route add 10.91.4.0/27 via 10.91.4.146

# Hikari
ip route add default via 10.91.4.113
ip route add 10.91.3.224/27 via 10.91.4.150

# Asuka
ip route add default via 10.91.4.117
ip route add 10.91.3.128/26 via 10.91.4.154
ip route add 10.91.4.48/29 via 10.91.4.158

# Shigeru
ip route add default via 10.91.4.129
ip route add 10.91.4.88/29 via 10.91.4.162

# Fuyutsuki
ip route add default via 10.91.4.133
ip route add 10.91.3.192/27 via 10.91.4.166
ip route add 10.91.4.72/29 via 10.91.4.170

#Kaji	
ip route add default via 10.91.4.121
#Misato	
ip route add default via 10.91.4.125
#Mari	
ip route add default via 10.91.4.137
#Rei	
ip route add default via 10.91.4.141
#Shinji	
ip route add default via 10.91.4.145
#Kaworu	
ip route add default via 10.91.4.149
#Kensuke	
ip route add default via 10.91.4.153
#Ritsuko	
ip route add default via 10.91.4.157
#Makoto	
ip route add default via 10.91.4.161
#Maya	
ip route add default via 10.91.4.165
#Toji	
ip route add default via 10.91.4.169