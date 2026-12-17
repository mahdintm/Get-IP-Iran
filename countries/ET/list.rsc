# NetAtlas country list: ET
# Source: https://netatlas.negincloud.com/downloads/et
# Data: https://netatlas.negincloud.com/json_lists/et.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 18 | IPv6 prefixes: 6
/ip firewall address-list remove [/ip firewall address-list find list=ET]
/ip firewall address-list
:do { add address=102.200.156.0/22 list=ET} on-error={}
:do { add address=102.203.224.0/22 list=ET} on-error={}
:do { add address=102.204.190.0/23 list=ET} on-error={}
:do { add address=102.208.96.0/22 list=ET} on-error={}
:do { add address=102.208.136.0/22 list=ET} on-error={}
:do { add address=102.211.105.0/24 list=ET} on-error={}
:do { add address=102.212.10.0/24 list=ET} on-error={}
:do { add address=102.212.68.0/22 list=ET} on-error={}
:do { add address=102.213.68.0/22 list=ET} on-error={}
:do { add address=102.218.0.0/22 list=ET} on-error={}
:do { add address=102.218.48.0/22 list=ET} on-error={}
:do { add address=164.160.184.0/22 list=ET} on-error={}
:do { add address=196.49.98.0/24 list=ET} on-error={}
:do { add address=196.60.116.0/24 list=ET} on-error={}
:do { add address=196.188.0.0/14 list=ET} on-error={}
:do { add address=197.154.0.0/16 list=ET} on-error={}
:do { add address=197.156.64.0/18 list=ET} on-error={}
:do { add address=213.55.64.0/18 list=ET} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=ET]
/ipv6 firewall address-list
:do { add address=2001:43f8:1710::/47 list=ET} on-error={}
:do { add address=2c0e:c000::/24 list=ET} on-error={}
:do { add address=2c0f:36c0::/32 list=ET} on-error={}
:do { add address=2c0f:3c40::/32 list=ET} on-error={}
:do { add address=2c0f:6f00::/32 list=ET} on-error={}
:do { add address=2c0f:f348::/32 list=ET} on-error={}
