#!/bin/bash
/usr/lib/frr/frrinit.sh start
# Docker uses 127.0.0.11 for DNS, so dnsmasq listens only on the address of the lab network
dnsmasq --listen-address="$(hostname -i | awk '{print $1}')" --bind-interfaces
touch /run/bgp.txt
while true; do
  { vtysh -c "show bgp ipv4 summary"; echo; vtysh -c "show ip route bgp"; } > /run/bgp.tmp 2>&1; mv /run/bgp.tmp /run/bgp.txt
  sleep 2
done &
exec nginx -g 'daemon off;'
