# NetAtlas country list: NU
# Source: https://netatlas.negincloud.com/downloads/nu
# Data: https://netatlas.negincloud.com/json_lists/nu.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=NU]
/ip firewall address-list
:do { add address=49.156.48.0/22 list=NU} on-error={}
:do { add address=202.59.4.0/22 list=NU} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=NU]
/ipv6 firewall address-list
:do { add address=2001:df0:8c::/48 list=NU} on-error={}
:do { add address=2402:1220::/32 list=NU} on-error={}
