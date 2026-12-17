# NetAtlas country list: NF
# Source: https://netatlas.negincloud.com/downloads/nf
# Data: https://netatlas.negincloud.com/json_lists/nf.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=NF]
/ip firewall address-list
:do { add address=103.43.204.0/23 list=NF} on-error={}
:do { add address=203.142.221.0/24 list=NF} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=NF]
/ipv6 firewall address-list
:do { add address=2001:df0:20c::/48 list=NF} on-error={}
