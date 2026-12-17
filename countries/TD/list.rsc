# NetAtlas country list: TD
# Source: https://netatlas.negincloud.com/downloads/td
# Data: https://netatlas.negincloud.com/json_lists/td.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 19 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=TD]
/ip firewall address-list
:do { add address=41.242.152.0/21 list=TD} on-error={}
:do { add address=102.23.84.0/22 list=TD} on-error={}
:do { add address=102.131.56.0/22 list=TD} on-error={}
:do { add address=102.164.244.0/22 list=TD} on-error={}
:do { add address=102.211.107.0/24 list=TD} on-error={}
:do { add address=102.212.248.0/22 list=TD} on-error={}
:do { add address=102.218.112.0/22 list=TD} on-error={}
:do { add address=102.220.196.0/22 list=TD} on-error={}
:do { add address=102.223.48.0/22 list=TD} on-error={}
:do { add address=102.223.192.0/22 list=TD} on-error={}
:do { add address=154.68.128.0/19 list=TD} on-error={}
:do { add address=154.73.112.0/22 list=TD} on-error={}
:do { add address=154.73.160.0/21 list=TD} on-error={}
:do { add address=169.239.120.0/22 list=TD} on-error={}
:do { add address=169.255.152.0/22 list=TD} on-error={}
:do { add address=196.49.92.0/24 list=TD} on-error={}
:do { add address=196.60.106.0/24 list=TD} on-error={}
:do { add address=196.223.42.0/24 list=TD} on-error={}
:do { add address=197.149.128.0/22 list=TD} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=TD]
/ipv6 firewall address-list
:do { add address=2001:43f8:16a0::/47 list=TD} on-error={}
:do { add address=2001:43fd:2000::/48 list=TD} on-error={}
:do { add address=2c0f:5a80::/32 list=TD} on-error={}
:do { add address=2c0f:eb98::/32 list=TD} on-error={}
:do { add address=2c0f:f5c8::/32 list=TD} on-error={}
