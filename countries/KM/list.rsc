# NetAtlas country list: KM
# Source: https://netatlas.negincloud.com/downloads/km
# Data: https://netatlas.negincloud.com/json_lists/km.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 6 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=KM]
/ip firewall address-list
:do { add address=102.202.32.0/22 list=KM} on-error={}
:do { add address=102.204.47.0/24 list=KM} on-error={}
:do { add address=102.207.176.0/22 list=KM} on-error={}
:do { add address=102.223.120.0/22 list=KM} on-error={}
:do { add address=164.160.136.0/22 list=KM} on-error={}
:do { add address=197.255.224.0/20 list=KM} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=KM]
/ipv6 firewall address-list
:do { add address=2c0f:f2c8::/32 list=KM} on-error={}
:do { add address=2c0f:f560::/32 list=KM} on-error={}
