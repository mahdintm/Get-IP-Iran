# NetAtlas country list: KN
# Source: https://netatlas.negincloud.com/downloads/kn
# Data: https://netatlas.negincloud.com/json_lists/kn.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 23 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=KN]
/ip firewall address-list
:do { add address=23.131.208.0/24 list=KN} on-error={}
:do { add address=23.137.40.0/24 list=KN} on-error={}
:do { add address=45.42.252.0/22 list=KN} on-error={}
:do { add address=66.198.225.0/24 list=KN} on-error={}
:do { add address=85.137.181.0/24 list=KN} on-error={}
:do { add address=89.39.66.0/24 list=KN} on-error={}
:do { add address=104.245.228.0/22 list=KN} on-error={}
:do { add address=104.251.180.0/22 list=KN} on-error={}
:do { add address=149.112.30.0/24 list=KN} on-error={}
:do { add address=153.56.255.0/24 list=KN} on-error={}
:do { add address=170.39.88.0/24 list=KN} on-error={}
:do { add address=173.249.168.0/22 list=KN} on-error={}
:do { add address=188.191.144.0/24 list=KN} on-error={}
:do { add address=198.167.192.0/19 list=KN} on-error={}
:do { add address=199.21.164.0/22 list=KN} on-error={}
:do { add address=204.16.8.0/22 list=KN} on-error={}
:do { add address=204.19.200.0/22 list=KN} on-error={}
:do { add address=207.167.92.0/22 list=KN} on-error={}
:do { add address=208.70.92.0/22 list=KN} on-error={}
:do { add address=208.81.160.0/22 list=KN} on-error={}
:do { add address=208.87.144.0/22 list=KN} on-error={}
:do { add address=209.99.184.0/21 list=KN} on-error={}
:do { add address=216.211.197.0/24 list=KN} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=KN]
/ipv6 firewall address-list
:do { add address=2602:f3fc::/36 list=KN} on-error={}
:do { add address=2602:fb78::/40 list=KN} on-error={}
:do { add address=2620:18:c000::/48 list=KN} on-error={}
:do { add address=2620:6b:2000::/48 list=KN} on-error={}
:do { add address=2a0e:ad80::/29 list=KN} on-error={}
