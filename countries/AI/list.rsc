# NetAtlas country list: AI
# Source: https://netatlas.negincloud.com/downloads/ai
# Data: https://netatlas.negincloud.com/json_lists/ai.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 9 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=AI]
/ip firewall address-list
:do { add address=104.192.92.0/22 list=AI} on-error={}
:do { add address=104.193.196.0/22 list=AI} on-error={}
:do { add address=104.255.176.0/22 list=AI} on-error={}
:do { add address=162.251.108.0/22 list=AI} on-error={}
:do { add address=162.254.188.0/22 list=AI} on-error={}
:do { add address=192.30.124.0/24 list=AI} on-error={}
:do { add address=195.149.107.0/24 list=AI} on-error={}
:do { add address=204.14.248.0/21 list=AI} on-error={}
:do { add address=208.66.48.0/21 list=AI} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=AI]
/ipv6 firewall address-list
:do { add address=2602:f871::/40 list=AI} on-error={}
:do { add address=2602:fd72::/36 list=AI} on-error={}
:do { add address=2605:6280::/32 list=AI} on-error={}
