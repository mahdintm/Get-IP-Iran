# NetAtlas country list: FO
# Source: https://netatlas.negincloud.com/downloads/fo
# Data: https://netatlas.negincloud.com/json_lists/fo.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 14 | IPv6 prefixes: 4
/ip firewall address-list remove [/ip firewall address-list find list=FO]
/ip firewall address-list
:do { add address=46.227.112.0/21 list=FO} on-error={}
:do { add address=80.77.128.0/20 list=FO} on-error={}
:do { add address=81.18.224.0/20 list=FO} on-error={}
:do { add address=81.25.176.0/20 list=FO} on-error={}
:do { add address=88.85.32.0/19 list=FO} on-error={}
:do { add address=178.19.192.0/20 list=FO} on-error={}
:do { add address=185.74.208.0/22 list=FO} on-error={}
:do { add address=185.88.228.0/22 list=FO} on-error={}
:do { add address=185.171.172.0/22 list=FO} on-error={}
:do { add address=193.34.104.0/22 list=FO} on-error={}
:do { add address=195.80.36.0/22 list=FO} on-error={}
:do { add address=198.137.136.0/22 list=FO} on-error={}
:do { add address=212.55.32.0/19 list=FO} on-error={}
:do { add address=217.172.80.0/20 list=FO} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=FO]
/ipv6 firewall address-list
:do { add address=2a02:e90::/29 list=FO} on-error={}
:do { add address=2a03:ee00::/32 list=FO} on-error={}
:do { add address=2a0a:d500::/29 list=FO} on-error={}
:do { add address=2a0f:38c0::/29 list=FO} on-error={}
