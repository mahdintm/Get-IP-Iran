# NetAtlas country list: TK
# Source: https://netatlas.negincloud.com/downloads/tk
# Data: https://netatlas.negincloud.com/json_lists/tk.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 3 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=TK]
/ip firewall address-list
:do { add address=27.96.24.0/21 list=TK} on-error={}
:do { add address=194.0.38.0/23 list=TK} on-error={}
:do { add address=194.0.40.0/23 list=TK} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=TK]
/ipv6 firewall address-list
:do { add address=2001:678:50::/48 list=TK} on-error={}
:do { add address=2001:678:54::/48 list=TK} on-error={}
:do { add address=2001:678:58::/48 list=TK} on-error={}
:do { add address=2001:678:5c::/48 list=TK} on-error={}
:do { add address=2402:7200::/32 list=TK} on-error={}
