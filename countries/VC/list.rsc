# NetAtlas country list: VC
# Source: https://netatlas.negincloud.com/downloads/vc
# Data: https://netatlas.negincloud.com/json_lists/vc.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 12 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=VC]
/ip firewall address-list
:do { add address=23.170.80.0/24 list=VC} on-error={}
:do { add address=45.42.232.0/22 list=VC} on-error={}
:do { add address=91.230.190.0/24 list=VC} on-error={}
:do { add address=104.219.24.0/22 list=VC} on-error={}
:do { add address=104.255.232.0/22 list=VC} on-error={}
:do { add address=162.212.210.0/23 list=VC} on-error={}
:do { add address=192.58.140.0/23 list=VC} on-error={}
:do { add address=199.192.224.0/23 list=VC} on-error={}
:do { add address=204.13.240.0/22 list=VC} on-error={}
:do { add address=206.83.47.0/24 list=VC} on-error={}
:do { add address=207.191.240.0/21 list=VC} on-error={}
:do { add address=208.84.200.0/21 list=VC} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=VC]
/ipv6 firewall address-list
:do { add address=2001:505:141::/48 list=VC} on-error={}
:do { add address=2600:1e00::/28 list=VC} on-error={}
:do { add address=2602:fce4::/36 list=VC} on-error={}
