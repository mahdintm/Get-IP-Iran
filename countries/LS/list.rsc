# NetAtlas country list: LS
# Source: https://netatlas.negincloud.com/downloads/ls
# Data: https://netatlas.negincloud.com/json_lists/ls.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 20 | IPv6 prefixes: 8
/ip firewall address-list remove [/ip firewall address-list find list=LS]
/ip firewall address-list
:do { add address=41.76.16.0/21 list=LS} on-error={}
:do { add address=41.191.200.0/21 list=LS} on-error={}
:do { add address=41.203.176.0/20 list=LS} on-error={}
:do { add address=64.57.112.0/20 list=LS} on-error={}
:do { add address=102.36.240.0/22 list=LS} on-error={}
:do { add address=102.203.194.0/23 list=LS} on-error={}
:do { add address=102.214.112.0/22 list=LS} on-error={}
:do { add address=129.232.0.0/17 list=LS} on-error={}
:do { add address=154.66.108.0/22 list=LS} on-error={}
:do { add address=156.0.0.0/18 list=LS} on-error={}
:do { add address=196.4.255.0/24 list=LS} on-error={}
:do { add address=196.11.175.0/24 list=LS} on-error={}
:do { add address=196.43.249.0/24 list=LS} on-error={}
:do { add address=196.202.240.0/21 list=LS} on-error={}
:do { add address=196.223.24.0/24 list=LS} on-error={}
:do { add address=197.155.192.0/20 list=LS} on-error={}
:do { add address=197.189.128.0/18 list=LS} on-error={}
:do { add address=197.220.128.0/19 list=LS} on-error={}
:do { add address=197.231.32.0/19 list=LS} on-error={}
:do { add address=197.254.128.0/18 list=LS} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=LS]
/ipv6 firewall address-list
:do { add address=2001:43f8:210::/48 list=LS} on-error={}
:do { add address=2001:43f8:1170::/48 list=LS} on-error={}
:do { add address=2c0f:3140::/32 list=LS} on-error={}
:do { add address=2c0f:3480::/32 list=LS} on-error={}
:do { add address=2c0f:f130::/32 list=LS} on-error={}
:do { add address=2c0f:fd00::/32 list=LS} on-error={}
:do { add address=2c0f:fe58::/32 list=LS} on-error={}
:do { add address=2c0f:ffa8::/32 list=LS} on-error={}
