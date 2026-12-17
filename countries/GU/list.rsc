# NetAtlas country list: GU
# Source: https://netatlas.negincloud.com/downloads/gu
# Data: https://netatlas.negincloud.com/json_lists/gu.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 27 | IPv6 prefixes: 11
/ip firewall address-list remove [/ip firewall address-list find list=GU]
/ip firewall address-list
:do { add address=43.240.88.0/22 list=GU} on-error={}
:do { add address=43.247.60.0/22 list=GU} on-error={}
:do { add address=49.128.107.0/24 list=GU} on-error={}
:do { add address=101.99.128.0/17 list=GU} on-error={}
:do { add address=103.3.240.0/22 list=GU} on-error={}
:do { add address=103.7.100.0/22 list=GU} on-error={}
:do { add address=103.17.112.0/22 list=GU} on-error={}
:do { add address=103.115.192.0/23 list=GU} on-error={}
:do { add address=103.142.152.0/23 list=GU} on-error={}
:do { add address=103.212.24.0/22 list=GU} on-error={}
:do { add address=114.142.192.0/18 list=GU} on-error={}
:do { add address=116.68.0.0/19 list=GU} on-error={}
:do { add address=117.20.120.0/21 list=GU} on-error={}
:do { add address=121.55.192.0/18 list=GU} on-error={}
:do { add address=139.5.136.0/22 list=GU} on-error={}
:do { add address=168.123.0.0/16 list=GU} on-error={}
:do { add address=182.173.192.0/18 list=GU} on-error={}
:do { add address=192.149.202.0/24 list=GU} on-error={}
:do { add address=202.22.176.0/20 list=GU} on-error={}
:do { add address=202.47.144.0/20 list=GU} on-error={}
:do { add address=202.123.128.0/19 list=GU} on-error={}
:do { add address=202.128.0.0/19 list=GU} on-error={}
:do { add address=202.128.64.0/19 list=GU} on-error={}
:do { add address=202.131.160.0/19 list=GU} on-error={}
:do { add address=202.151.64.0/19 list=GU} on-error={}
:do { add address=203.95.8.0/21 list=GU} on-error={}
:do { add address=203.215.52.0/22 list=GU} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=GU]
/ipv6 firewall address-list
:do { add address=2001:de9:4000::/48 list=GU} on-error={}
:do { add address=2001:def:c000::/47 list=GU} on-error={}
:do { add address=2001:df7:df80::/48 list=GU} on-error={}
:do { add address=2401:58c0::/32 list=GU} on-error={}
:do { add address=2402:6200::/32 list=GU} on-error={}
:do { add address=2404:380::/32 list=GU} on-error={}
:do { add address=2404:8c00::/32 list=GU} on-error={}
:do { add address=2404:9a00::/32 list=GU} on-error={}
:do { add address=2405:7400::/32 list=GU} on-error={}
:do { add address=2405:8d00::/32 list=GU} on-error={}
:do { add address=2604:49c0::/32 list=GU} on-error={}
