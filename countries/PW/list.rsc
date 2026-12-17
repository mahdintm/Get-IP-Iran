# NetAtlas country list: PW
# Source: https://netatlas.negincloud.com/downloads/pw
# Data: https://netatlas.negincloud.com/json_lists/pw.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 4 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=PW]
/ip firewall address-list
:do { add address=103.30.248.0/22 list=PW} on-error={}
:do { add address=103.159.28.0/23 list=PW} on-error={}
:do { add address=103.251.132.0/23 list=PW} on-error={}
:do { add address=202.124.224.0/20 list=PW} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=PW]
/ipv6 firewall address-list
:do { add address=2001:67c:ec8::/48 list=PW} on-error={}
:do { add address=2401:6e0::/32 list=PW} on-error={}
:do { add address=2404:7800::/32 list=PW} on-error={}
