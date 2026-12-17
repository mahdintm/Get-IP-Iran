# NetAtlas country list: AX
# Source: https://netatlas.negincloud.com/downloads/ax
# Data: https://netatlas.negincloud.com/json_lists/ax.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 3 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=AX]
/ip firewall address-list
:do { add address=91.210.154.0/24 list=AX} on-error={}
:do { add address=185.84.30.0/23 list=AX} on-error={}
:do { add address=217.29.224.0/20 list=AX} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=AX]
/ipv6 firewall address-list
:do { add address=2a04:e100::/29 list=AX} on-error={}
:do { add address=2a0d:79c0::/32 list=AX} on-error={}
