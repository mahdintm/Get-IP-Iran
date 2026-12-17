# NetAtlas country list: SR
# Source: https://netatlas.negincloud.com/downloads/sr
# Data: https://netatlas.negincloud.com/json_lists/sr.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 12 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=SR]
/ip firewall address-list
:do { add address=45.68.20.0/23 list=SR} on-error={}
:do { add address=45.68.22.0/24 list=SR} on-error={}
:do { add address=138.186.208.0/22 list=SR} on-error={}
:do { add address=168.121.84.0/22 list=SR} on-error={}
:do { add address=168.195.216.0/22 list=SR} on-error={}
:do { add address=186.179.128.0/17 list=SR} on-error={}
:do { add address=190.2.172.0/22 list=SR} on-error={}
:do { add address=190.98.0.0/17 list=SR} on-error={}
:do { add address=200.1.156.0/22 list=SR} on-error={}
:do { add address=200.1.208.0/21 list=SR} on-error={}
:do { add address=200.2.160.0/19 list=SR} on-error={}
:do { add address=200.7.148.0/22 list=SR} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=SR]
/ipv6 firewall address-list
:do { add address=2801:109::/44 list=SR} on-error={}
:do { add address=2803:a10::/32 list=SR} on-error={}
:do { add address=2803:6e00::/32 list=SR} on-error={}
:do { add address=2803:a200::/32 list=SR} on-error={}
:do { add address=2803:ff40::/32 list=SR} on-error={}
