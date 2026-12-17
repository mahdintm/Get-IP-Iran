# NetAtlas country list: GY
# Source: https://netatlas.negincloud.com/downloads/gy
# Data: https://netatlas.negincloud.com/json_lists/gy.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 13 | IPv6 prefixes: 8
/ip firewall address-list remove [/ip firewall address-list find list=GY]
/ip firewall address-list
:do { add address=138.94.248.0/22 list=GY} on-error={}
:do { add address=168.232.144.0/22 list=GY} on-error={}
:do { add address=179.51.205.0/24 list=GY} on-error={}
:do { add address=181.41.64.0/18 list=GY} on-error={}
:do { add address=181.177.216.0/22 list=GY} on-error={}
:do { add address=181.199.224.0/19 list=GY} on-error={}
:do { add address=190.80.0.0/17 list=GY} on-error={}
:do { add address=190.93.36.0/22 list=GY} on-error={}
:do { add address=190.97.100.0/22 list=GY} on-error={}
:do { add address=190.108.196.0/22 list=GY} on-error={}
:do { add address=190.108.200.0/21 list=GY} on-error={}
:do { add address=190.108.208.0/21 list=GY} on-error={}
:do { add address=190.124.220.0/22 list=GY} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=GY]
/ipv6 firewall address-list
:do { add address=2800:3c0::/32 list=GY} on-error={}
:do { add address=2801:16:e0::/48 list=GY} on-error={}
:do { add address=2803:d00::/32 list=GY} on-error={}
:do { add address=2803:2630::/32 list=GY} on-error={}
:do { add address=2803:77e0::/32 list=GY} on-error={}
:do { add address=2803:da00::/32 list=GY} on-error={}
:do { add address=2803:e340::/32 list=GY} on-error={}
:do { add address=2803:f110::/32 list=GY} on-error={}
