# NetAtlas country list: MF
# Source: https://netatlas.negincloud.com/downloads/mf
# Data: https://netatlas.negincloud.com/json_lists/mf.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 7 | IPv6 prefixes: 4
/ip firewall address-list remove [/ip firewall address-list find list=MF]
/ip firewall address-list
:do { add address=23.138.120.0/24 list=MF} on-error={}
:do { add address=148.64.60.0/23 list=MF} on-error={}
:do { add address=149.112.46.0/23 list=MF} on-error={}
:do { add address=158.222.40.0/23 list=MF} on-error={}
:do { add address=192.96.136.0/23 list=MF} on-error={}
:do { add address=192.139.192.0/24 list=MF} on-error={}
:do { add address=204.27.52.0/22 list=MF} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=MF]
/ipv6 firewall address-list
:do { add address=2602:fb4a::/40 list=MF} on-error={}
:do { add address=2602:fb4b::/40 list=MF} on-error={}
:do { add address=2602:ff07::/36 list=MF} on-error={}
:do { add address=2604:25e0::/32 list=MF} on-error={}
