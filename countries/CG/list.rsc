# NetAtlas country list: CG
# Source: https://netatlas.negincloud.com/downloads/cg
# Data: https://netatlas.negincloud.com/json_lists/cg.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 22 | IPv6 prefixes: 10
/ip firewall address-list remove [/ip firewall address-list find list=CG]
/ip firewall address-list
:do { add address=41.75.64.0/20 list=CG} on-error={}
:do { add address=102.64.116.0/22 list=CG} on-error={}
:do { add address=102.129.64.0/19 list=CG} on-error={}
:do { add address=102.141.0.0/18 list=CG} on-error={}
:do { add address=102.204.124.0/24 list=CG} on-error={}
:do { add address=102.209.72.0/22 list=CG} on-error={}
:do { add address=102.213.232.0/22 list=CG} on-error={}
:do { add address=102.220.244.0/22 list=CG} on-error={}
:do { add address=102.223.220.0/22 list=CG} on-error={}
:do { add address=160.113.0.0/16 list=CG} on-error={}
:do { add address=164.160.16.0/22 list=CG} on-error={}
:do { add address=169.255.72.0/22 list=CG} on-error={}
:do { add address=169.255.120.0/22 list=CG} on-error={}
:do { add address=196.43.240.0/24 list=CG} on-error={}
:do { add address=196.49.56.0/24 list=CG} on-error={}
:do { add address=196.49.60.0/24 list=CG} on-error={}
:do { add address=196.60.56.0/24 list=CG} on-error={}
:do { add address=196.223.32.0/24 list=CG} on-error={}
:do { add address=197.149.136.0/22 list=CG} on-error={}
:do { add address=197.157.252.0/22 list=CG} on-error={}
:do { add address=197.214.128.0/17 list=CG} on-error={}
:do { add address=197.255.176.0/20 list=CG} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=CG]
/ipv6 firewall address-list
:do { add address=2001:43f8:6a0::/46 list=CG} on-error={}
:do { add address=2001:43fc:f000::/48 list=CG} on-error={}
:do { add address=2c0f:1180::/32 list=CG} on-error={}
:do { add address=2c0f:7600::/32 list=CG} on-error={}
:do { add address=2c0f:ead8::/32 list=CG} on-error={}
:do { add address=2c0f:ef58::/32 list=CG} on-error={}
:do { add address=2c0f:f048::/32 list=CG} on-error={}
:do { add address=2c0f:f220::/32 list=CG} on-error={}
:do { add address=2c0f:f568::/32 list=CG} on-error={}
:do { add address=2c0f:f920::/32 list=CG} on-error={}
