# NetAtlas country list: GQ
# Source: https://netatlas.negincloud.com/downloads/gq
# Data: https://netatlas.negincloud.com/json_lists/gq.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 11 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=GQ]
/ip firewall address-list
:do { add address=41.79.48.0/22 list=GQ} on-error={}
:do { add address=102.164.248.0/21 list=GQ} on-error={}
:do { add address=102.213.52.0/23 list=GQ} on-error={}
:do { add address=102.223.24.0/22 list=GQ} on-error={}
:do { add address=105.235.224.0/20 list=GQ} on-error={}
:do { add address=154.73.56.0/22 list=GQ} on-error={}
:do { add address=164.160.84.0/22 list=GQ} on-error={}
:do { add address=169.239.112.0/22 list=GQ} on-error={}
:do { add address=196.251.240.0/22 list=GQ} on-error={}
:do { add address=197.149.168.0/22 list=GQ} on-error={}
:do { add address=197.214.64.0/20 list=GQ} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=GQ]
/ipv6 firewall address-list
:do { add address=2c0f:f180::/32 list=GQ} on-error={}
:do { add address=2c0f:f840::/32 list=GQ} on-error={}
:do { add address=2c0f:f8c0::/32 list=GQ} on-error={}
