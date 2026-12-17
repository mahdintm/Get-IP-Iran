# NetAtlas country list: CV
# Source: https://netatlas.negincloud.com/downloads/cv
# Data: https://netatlas.negincloud.com/json_lists/cv.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 23 | IPv6 prefixes: 6
/ip firewall address-list remove [/ip firewall address-list find list=CV]
/ip firewall address-list
:do { add address=41.74.128.0/20 list=CV} on-error={}
:do { add address=41.79.124.0/22 list=CV} on-error={}
:do { add address=41.215.208.0/20 list=CV} on-error={}
:do { add address=41.221.192.0/20 list=CV} on-error={}
:do { add address=102.69.151.0/24 list=CV} on-error={}
:do { add address=102.207.152.0/22 list=CV} on-error={}
:do { add address=102.209.52.0/22 list=CV} on-error={}
:do { add address=102.209.160.0/22 list=CV} on-error={}
:do { add address=102.211.8.0/22 list=CV} on-error={}
:do { add address=102.212.81.0/24 list=CV} on-error={}
:do { add address=102.212.175.0/24 list=CV} on-error={}
:do { add address=102.213.204.0/22 list=CV} on-error={}
:do { add address=102.214.188.0/24 list=CV} on-error={}
:do { add address=102.216.132.0/24 list=CV} on-error={}
:do { add address=102.219.86.0/23 list=CV} on-error={}
:do { add address=102.220.164.0/22 list=CV} on-error={}
:do { add address=102.222.140.0/22 list=CV} on-error={}
:do { add address=165.90.96.0/19 list=CV} on-error={}
:do { add address=169.239.12.0/22 list=CV} on-error={}
:do { add address=196.49.96.0/24 list=CV} on-error={}
:do { add address=196.60.112.0/24 list=CV} on-error={}
:do { add address=197.255.128.0/20 list=CV} on-error={}
:do { add address=213.150.192.0/21 list=CV} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=CV]
/ipv6 firewall address-list
:do { add address=2001:43f8:16c0::/47 list=CV} on-error={}
:do { add address=2001:43fc:1000::/48 list=CV} on-error={}
:do { add address=2001:43fd:5000::/48 list=CV} on-error={}
:do { add address=2c0f:f420::/32 list=CV} on-error={}
:do { add address=2c0f:f438::/32 list=CV} on-error={}
:do { add address=2c0f:f498::/32 list=CV} on-error={}
