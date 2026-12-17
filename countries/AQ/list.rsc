# NetAtlas country list: AQ
# Source: https://netatlas.negincloud.com/downloads/aq
# Data: https://netatlas.negincloud.com/json_lists/aq.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 3 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=AQ]
/ip firewall address-list
:do { add address=23.154.160.0/24 list=AQ} on-error={}
:do { add address=131.143.220.0/23 list=AQ} on-error={}
:do { add address=209.127.204.0/24 list=AQ} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=AQ]
/ipv6 firewall address-list
:do { add address=2604:17c0::/32 list=AQ} on-error={}
