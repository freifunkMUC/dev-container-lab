FROM wbitt/network-multitool:extra@sha256:4f0eb76de357295b7753d809c1f9ef1d8922cb76de288edbb3873aad7bea383d
# iproute2, bind-tools, tcpdump and socat: the multi-PoP tests rely on their
# exact output and options. iputils (ping -D), coreutils (date +%N), curl and
# python3: the client traffic monitor (tests/clientmon.sh, tests/monsrv.py).
RUN apk add dnsmasq dhcpcd nftables iproute2 bind-tools tcpdump socat ndisc6 \
	iputils coreutils curl python3
