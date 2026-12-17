# NetAtlas country list: DJ
# Source: https://netatlas.negincloud.com/downloads/dj
# Data: https://netatlas.negincloud.com/json_lists/dj.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 8 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=DJ]
/ip firewall address-list
:do { add address=41.189.224.0/19 list=DJ} on-error={}
:do { add address=102.202.232.0/22 list=DJ} on-error={}
:do { add address=102.205.104.0/23 list=DJ} on-error={}
:do { add address=102.214.90.0/24 list=DJ} on-error={}
:do { add address=196.49.10.0/24 list=DJ} on-error={}
:do { add address=196.201.192.0/20 list=DJ} on-error={}
:do { add address=196.223.38.0/24 list=DJ} on-error={}
:do { add address=197.241.0.0/17 list=DJ} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=DJ]
/ipv6 firewall address-list
:do { add address=2001:4298::/32 list=DJ} on-error={}
:do { add address=2001:43f8:9c0::/47 list=DJ} on-error={}
:do { add address=2c0f:44c0::/32 list=DJ} on-error={}
