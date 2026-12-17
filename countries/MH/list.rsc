# NetAtlas country list: MH
# Source: https://netatlas.negincloud.com/downloads/mh
# Data: https://netatlas.negincloud.com/json_lists/mh.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 8 | IPv6 prefixes: 4
/ip firewall address-list remove [/ip firewall address-list find list=MH]
/ip firewall address-list
:do { add address=81.30.106.0/24 list=MH} on-error={}
:do { add address=85.149.128.0/18 list=MH} on-error={}
:do { add address=103.202.148.0/22 list=MH} on-error={}
:do { add address=117.103.88.0/21 list=MH} on-error={}
:do { add address=185.201.244.0/22 list=MH} on-error={}
:do { add address=185.207.196.0/22 list=MH} on-error={}
:do { add address=203.78.152.0/22 list=MH} on-error={}
:do { add address=204.236.0.0/19 list=MH} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=MH]
/ipv6 firewall address-list
:do { add address=2405:400::/32 list=MH} on-error={}
:do { add address=2a0f:4a80::/29 list=MH} on-error={}
:do { add address=2a13:77c0::/29 list=MH} on-error={}
:do { add address=2a14:7d40::/29 list=MH} on-error={}
