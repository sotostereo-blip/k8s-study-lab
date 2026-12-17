# A host outside the Kubernetes cluster for the CKNE labs:
#   - FRR: a BGP router (AS 65000) that accepts sessions from any node in AS 65001
#   - nginx: http://router answers with the IP address of the client (to check the egress IP)
#   - dnsmasq: the "company" DNS server for the zone corp.lab (port 53)
FROM alpine:3.22
RUN apk add --no-cache bash curl frr nginx dnsmasq iproute2 jq tcpdump \
 && sed -i 's/^bgpd=no/bgpd=yes/' /etc/frr/daemons
COPY frr.conf /etc/frr/frr.conf
COPY nginx.conf /etc/nginx/nginx.conf
COPY dnsmasq.conf /etc/dnsmasq.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh && chown -R frr:frr /etc/frr
ENTRYPOINT ["/entrypoint.sh"]
