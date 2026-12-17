# NetAtlas country list: BL
# Source: https://netatlas.negincloud.com/downloads/bl
# Data: https://netatlas.negincloud.com/json_lists/bl.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 3 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=BL]
/ip firewall address-list
:do { add address=23.135.232.0/24 list=BL} on-error={}
:do { add address=149.112.20.0/24 list=BL} on-error={}
:do { add address=206.83.45.0/24 list=BL} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=BL]
/ipv6 firewall address-list
:do { add address=2001:504:111::/48 list=BL} on-error={}
:do { add address=2602:fb77::/48 list=BL} on-error={}
:do { add address=2602:fc69::/36 list=BL} on-error={}
