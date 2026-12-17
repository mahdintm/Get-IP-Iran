# NetAtlas country list: NE
# Source: https://netatlas.negincloud.com/downloads/ne
# Data: https://netatlas.negincloud.com/json_lists/ne.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 15 | IPv6 prefixes: 8
/ip firewall address-list remove [/ip firewall address-list find list=NE]
/ip firewall address-list
:do { add address=41.78.116.0/22 list=NE} on-error={}
:do { add address=41.138.32.0/19 list=NE} on-error={}
:do { add address=41.203.128.0/19 list=NE} on-error={}
:do { add address=102.200.244.0/22 list=NE} on-error={}
:do { add address=102.201.36.0/22 list=NE} on-error={}
:do { add address=102.201.72.0/22 list=NE} on-error={}
:do { add address=102.213.60.0/22 list=NE} on-error={}
:do { add address=102.213.244.0/22 list=NE} on-error={}
:do { add address=102.214.4.0/22 list=NE} on-error={}
:do { add address=102.215.84.0/22 list=NE} on-error={}
:do { add address=102.217.96.0/22 list=NE} on-error={}
:do { add address=102.220.24.0/22 list=NE} on-error={}
:do { add address=154.66.220.0/22 list=NE} on-error={}
:do { add address=154.127.80.0/20 list=NE} on-error={}
:do { add address=197.214.0.0/18 list=NE} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=NE]
/ipv6 firewall address-list
:do { add address=2001:43fe:1800::/48 list=NE} on-error={}
:do { add address=2001:43fe:3800::/48 list=NE} on-error={}
:do { add address=2001:43fe:5800::/48 list=NE} on-error={}
:do { add address=2c0f:1620::/32 list=NE} on-error={}
:do { add address=2c0f:3700::/32 list=NE} on-error={}
:do { add address=2c0f:6880::/32 list=NE} on-error={}
:do { add address=2c0f:eae8::/32 list=NE} on-error={}
:do { add address=2c0f:f8c8::/32 list=NE} on-error={}
