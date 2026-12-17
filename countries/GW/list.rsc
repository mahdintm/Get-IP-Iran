# NetAtlas country list: GW
# Source: https://netatlas.negincloud.com/downloads/gw
# Data: https://netatlas.negincloud.com/json_lists/gw.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 6 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=GW]
/ip firewall address-list
:do { add address=102.201.160.0/22 list=GW} on-error={}
:do { add address=102.219.174.0/23 list=GW} on-error={}
:do { add address=154.73.60.0/22 list=GW} on-error={}
:do { add address=196.49.130.0/24 list=GW} on-error={}
:do { add address=196.60.172.0/24 list=GW} on-error={}
:do { add address=197.214.80.0/20 list=GW} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=GW]
/ipv6 firewall address-list
:do { add address=2001:43f8:1a50::/47 list=GW} on-error={}
:do { add address=2c0f:ec50::/32 list=GW} on-error={}
:do { add address=2c0f:f928::/32 list=GW} on-error={}
