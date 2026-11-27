script

no 11
# 1. Izinkan paket balasan dari koneksi yang sudah dimulai lebih dulu
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 2. Blokir permintaan ping (echo-request) dari Node 2 dan Node 3 ke Node 1
iptables -A FORWARD -p icmp --icmp-type echo-request -s 10.91.4.59 -d 10.91.4.58 -j DROP
iptables -A FORWARD -p icmp --icmp-type echo-request -s 10.91.4.60 -d 10.91.4.58 -j DROP

no 12 (salah)
magi-casper
iptables -D OUTPUT -p UDP --dport 53 -j DROP
iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -p tcp --dport 5000 -j ACCEPT
iptables -P INPUT DROP

verif di magic-casper
ss -ltn | grep 5000
iptables -S
ping -c 3 8.8.8.8
apt-get update

unit-00
nc -zv 10.91.4.58 5000
ping -c 3 10.91.4.58

no 13
balthasar 
nano balthasar_fw.sh
```
iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

for IP in 10.91.4.58 10.91.4.66 10.91.4.67 10.91.4.68 10.91.3.130; do
    iptables -A INPUT -s "$IP" -p tcp --dport 5000 -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 5001 -j ACCEPT
done

iptables -A INPUT -p tcp --dport 5000 -j REJECT --reject-with tcp-reset
iptables -A INPUT -p tcp --dport 5001 -j REJECT --reject-with tcp-reset
```

/root/balthasar_fw.sh
ss -ltn | grep -E "5000|5001"

no 14
pen-pen 
nano pen-pen.sh
```
PILOT_START="01:00"
PILOT_STOP="09:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"
STAF_START="10:00"
STAF_STOP="16:00"

iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

for IP in 10.91.4.66 10.91.4.67 10.91.4.68 10.91.3.130; do
    iptables -A INPUT -s "$IP" -p icmp -m time --timestart "$PILOT_START" --timestop "$PILOT_STOP" --weekdays "$PILOT_DAYS" -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -m time --timestart "$PILOT_START" --timestop "$PILOT_STOP" --weekdays "$PILOT_DAYS" -j ACCEPT
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done

for IP in 10.91.4.74 10.91.4.75; do
    iptables -A INPUT -s "$IP" -p icmp -m time --timestart "$STAF_START" --timestop "$STAF_STOP" -j ACCEPT
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -m time --timestart "$STAF_START" --timestop "$STAF_STOP" -j ACCEPT
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done

for IP in 10.91.4.50 10.91.4.51 10.91.4.102; do
    iptables -A INPUT -s "$IP" -p icmp -j DROP
    iptables -A INPUT -s "$IP" -p tcp --dport 80 -j DROP
done

if ! ss -ltn | grep -q ":80 "; then
    nohup sh -c 'while true; do printf "HTTP/1.1 200 OK\r\nContent-Length: 18\r\n\r\nWelcome to Pen-Pen" | nc -l -p 80 -q 1; done' >/dev/null 2>&1 &
fi
```

chmod +x pen-pen.sh
/root/pen-pen.sh

no 15
tokyo3-cores
iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT

iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT


no 16
iptables -F INPUT
iptables -P INPUT ACCEPT

iptables -A INPUT -i lo -j ACCEPT

iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

for PORT in 22 23 3306; do
    iptables -A INPUT -s 10.91.4.51 -p tcp --dport "$PORT" -j LOG --log-prefix "SCAN-NERV: "
    iptables -A INPUT -s 10.91.4.51 -p tcp --dport "$PORT" -j REJECT --reject-with tcp-reset
done

iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

ss -ltn | grep -E "80|8080"

no 17
fuyutsuki
iptables -t nat -F PREROUTING
iptables -t nat -A PREROUTING -s 10.91.4.58 -d 10.91.4.82 -p tcp -j DNAT --to-destination 10.91.3.194

pen-pen
nc -l -p 9000

zeruel
nc -l -p 9000

casper
nc 10.91.4.82 9000

fuyutsuki
conntrack -L 2>/dev/null || grep 9000 /proc/net/nf_conntrack

no 18
shigeru
iptables -F FORWARD
iptables -P FORWARD ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A FORWARD -i eth0 -s 10.91.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT

iptables -A FORWARD -i eth0 -j DROP

casper
ping -c 3 10.91.4.82

lilith
ping -c 3 10.91.4.82

zeruel
ping -c 3 10.91.4.74

no 19
shigeru
iptables -I INPUT 1 -s 10.91.4.83 -j DROP
iptables -I OUTPUT 1 -d 10.91.4.83 -j DROP
iptables -I FORWARD 1 -s 10.91.4.83 -j DROP
iptables -I FORWARD 1 -d 10.91.4.83 -j DROP

zeruel
iptables -I INPUT 1 -s 10.91.4.83 -j DROP
iptables -I OUTPUT 1 -d 10.91.4.83 -j DROP

zeruel, lilith, armisael
nohup sh -c 'while true; do nc -l -p 9000; done' >/dev/null 2>&1 &

armisael
ping -c 2 -W 2 10.91.4.81

ping -c 2 -W 2 8.8.8.8
nc -zv -w 2 8.8.8.8 53; echo "Exit code: $?"

ping -c 2 -W 2 10.91.4.82
nc -zv -w 2 10.91.4.82 9000; echo "Exit code: $?"

ping -c 2 -W 2 10.91.4.74
nc -zv -w 2 10.91.4.74 9000; echo "Exit code: $?"

zeruel
ping -c 2 8.8.8.8
nc -zv -w 2 8.8.8.8 53; echo "Exit code: $?"

ping -c 2 10.91.4.74
nc -zv -w 2 10.91.4.74 9000; echo "Exit code: $?"