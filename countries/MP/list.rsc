# NetAtlas country list: MP
# Source: https://netatlas.negincloud.com/downloads/mp
# Data: https://netatlas.negincloud.com/json_lists/mp.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 7 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=MP]
/ip firewall address-list
:do { add address=45.117.196.0/22 list=MP} on-error={}
:do { add address=49.128.104.0/23 list=MP} on-error={}
:do { add address=49.128.106.0/24 list=MP} on-error={}
:do { add address=103.1.96.0/22 list=MP} on-error={}
:do { add address=103.57.232.0/22 list=MP} on-error={}
:do { add address=202.88.64.0/19 list=MP} on-error={}
:do { add address=210.23.80.0/20 list=MP} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=MP]
/ipv6 firewall address-list
:do { add address=2401:4e40::/32 list=MP} on-error={}
