# NetAtlas country list: TC
# Source: https://netatlas.negincloud.com/downloads/tc
# Data: https://netatlas.negincloud.com/json_lists/tc.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 7 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=TC]
/ip firewall address-list
:do { add address=65.255.48.0/20 list=TC} on-error={}
:do { add address=142.54.204.0/22 list=TC} on-error={}
:do { add address=192.203.37.0/24 list=TC} on-error={}
:do { add address=199.103.28.0/22 list=TC} on-error={}
:do { add address=199.182.192.0/22 list=TC} on-error={}
:do { add address=204.13.104.0/22 list=TC} on-error={}
:do { add address=204.110.56.0/21 list=TC} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=TC]
/ipv6 firewall address-list
:do { add address=2602:ff48::/36 list=TC} on-error={}
