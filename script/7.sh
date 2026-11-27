#!/bin/bash
# SOAL 7: Script Listener Netcat untuk Node MAGI (Casper, Balthasar, Melchior)

echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update && apt install -y iptables netcat-traditional
update-alternatives --set nc /bin/nc.traditional 2>/dev/null
pkill -f "nc -l -p" 2>/dev/null

# Default port 5000 (Untuk Magi-Balthasar ubah menjadi: for p in 5000 5001; do)
PORTS="5000"
if [ "$(hostname)" = "Magi-Balthasar" ]; then
    PORTS="5000 5001"
fi

for p in $PORTS; do
    setsid bash -c "while true; do nc -l -p $p >> /root/pesan-$p.txt; done" >/dev/null 2>&1 &
done

sleep 1
ss -ltn

# lilith
# echo "pesan untuk Casper" | nc -w 3 10.91.4.58 5000; echo "exit=$?"
# echo "pesan untuk Balthasar port 5000" | nc -w 3 10.91.4.59 5000; echo "exit=$?"
# echo "pesan untuk Balthasar port 5001" | nc -w 3 10.91.4.59 5001; echo "exit=$?"
# echo "pesan untuk Melchior" | nc -w 3 10.91.4.60 5000; echo "exit=$?"
