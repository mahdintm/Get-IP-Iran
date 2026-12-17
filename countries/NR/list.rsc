# NetAtlas country list: NR
# Source: https://netatlas.negincloud.com/downloads/nr
# Data: https://netatlas.negincloud.com/json_lists/nr.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 7 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=NR]
/ip firewall address-list
:do { add address=43.230.6.0/24 list=NR} on-error={}
:do { add address=103.20.124.0/24 list=NR} on-error={}
:do { add address=103.36.150.0/23 list=NR} on-error={}
:do { add address=103.49.173.0/24 list=NR} on-error={}
:do { add address=103.49.174.0/23 list=NR} on-error={}
:do { add address=203.98.224.0/19 list=NR} on-error={}
:do { add address=203.190.216.0/24 list=NR} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=NR]
/ipv6 firewall address-list
:do { add address=2403:ae80::/32 list=NR} on-error={}
:do { add address=2403:f600::/32 list=NR} on-error={}
