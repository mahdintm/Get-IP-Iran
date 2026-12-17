# NetAtlas country list: CK
# Source: https://netatlas.negincloud.com/downloads/ck
# Data: https://netatlas.negincloud.com/json_lists/ck.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=CK]
/ip firewall address-list
:do { add address=116.199.200.0/23 list=CK} on-error={}
:do { add address=202.65.32.0/19 list=CK} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=CK]
/ipv6 firewall address-list
:do { add address=2401:4d20::/32 list=CK} on-error={}
:do { add address=2407:5800::/32 list=CK} on-error={}
