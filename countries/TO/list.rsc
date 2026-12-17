# NetAtlas country list: TO
# Source: https://netatlas.negincloud.com/downloads/to
# Data: https://netatlas.negincloud.com/json_lists/to.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 11 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=TO]
/ip firewall address-list
:do { add address=43.255.148.0/22 list=TO} on-error={}
:do { add address=103.54.78.0/23 list=TO} on-error={}
:do { add address=103.124.187.0/24 list=TO} on-error={}
:do { add address=103.134.118.0/23 list=TO} on-error={}
:do { add address=103.154.96.0/23 list=TO} on-error={}
:do { add address=103.239.160.0/22 list=TO} on-error={}
:do { add address=103.242.126.0/23 list=TO} on-error={}
:do { add address=103.245.160.0/22 list=TO} on-error={}
:do { add address=175.176.144.0/21 list=TO} on-error={}
:do { add address=202.43.8.0/21 list=TO} on-error={}
:do { add address=202.134.24.0/21 list=TO} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=TO]
/ipv6 firewall address-list
:do { add address=2001:df4:7480::/48 list=TO} on-error={}
:do { add address=2400:6400::/32 list=TO} on-error={}
:do { add address=2400:80e0::/32 list=TO} on-error={}
:do { add address=2402:1940::/32 list=TO} on-error={}
:do { add address=2406:1500::/32 list=TO} on-error={}
