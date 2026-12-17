# NetAtlas country list: KI
# Source: https://netatlas.negincloud.com/downloads/ki
# Data: https://netatlas.negincloud.com/json_lists/ki.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 6 | IPv6 prefixes: 4
/ip firewall address-list remove [/ip firewall address-list find list=KI]
/ip firewall address-list
:do { add address=103.73.80.0/23 list=KI} on-error={}
:do { add address=103.250.0.0/22 list=KI} on-error={}
:do { add address=119.160.212.0/24 list=KI} on-error={}
:do { add address=202.1.22.0/23 list=KI} on-error={}
:do { add address=202.6.120.0/22 list=KI} on-error={}
:do { add address=202.58.248.0/22 list=KI} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=KI]
/ipv6 firewall address-list
:do { add address=2001:df7:b8c0::/48 list=KI} on-error={}
:do { add address=2401:dfc0::/32 list=KI} on-error={}
:do { add address=2402:1de0::/32 list=KI} on-error={}
:do { add address=2406:cd00::/32 list=KI} on-error={}
