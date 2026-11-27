#!/bin/sh
# SOAL 8: Script Listener HTTP Banner (Pen-Pen & Tokyo3-Core)

echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update && apt install -y netcat-traditional
update-alternatives --set nc /bin/nc.traditional 2>/dev/null
HN=$(hostname)
pkill -f "nc -l -p" 2>/dev/null

# Port 80 untuk Pen-Pen dan Tokyo3-Core
setsid sh -c "while true; do echo 'Welcome to $HN' | nc -l -p 80 -q 1; done" >/dev/null 2>&1 &

# Port 8080 khusus Tokyo3-Core
if [ "$HN" = "Tokyo3-Core" ]; then
    setsid sh -c "while true; do echo 'syifa imutz' | nc -l -p 8080 -q 1; done" >/dev/null 2>&1 &
fi

sleep 1
ss -ltn

# lilith
# echo | nc -w 3 10.91.3.194 80; echo "exit=$?"
# echo | nc -w 3 10.91.4.106 80; echo "exit=$?"
# echo | nc -w 3 10.91.4.106 8080; echo "exit=$?"
