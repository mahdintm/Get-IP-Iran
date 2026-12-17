# NetAtlas country list: SX
# Source: https://netatlas.negincloud.com/downloads/sx
# Data: https://netatlas.negincloud.com/json_lists/sx.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 10 | IPv6 prefixes: 7
/ip firewall address-list remove [/ip firewall address-list find list=SX]
/ip firewall address-list
:do { add address=131.161.84.0/22 list=SX} on-error={}
:do { add address=168.0.84.0/22 list=SX} on-error={}
:do { add address=168.197.108.0/22 list=SX} on-error={}
:do { add address=170.0.16.0/22 list=SX} on-error={}
:do { add address=190.102.0.0/19 list=SX} on-error={}
:do { add address=190.124.216.0/22 list=SX} on-error={}
:do { add address=190.185.64.0/19 list=SX} on-error={}
:do { add address=200.0.22.0/23 list=SX} on-error={}
:do { add address=200.7.32.0/19 list=SX} on-error={}
:do { add address=201.220.0.0/20 list=SX} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=SX]
/ipv6 firewall address-list
:do { add address=2001:13c7:6002::/48 list=SX} on-error={}
:do { add address=2800:280::/32 list=SX} on-error={}
:do { add address=2800:470::/32 list=SX} on-error={}
:do { add address=2803:51c0::/32 list=SX} on-error={}
:do { add address=2803:7380::/32 list=SX} on-error={}
:do { add address=2803:b340::/32 list=SX} on-error={}
:do { add address=2803:f940::/32 list=SX} on-error={}
