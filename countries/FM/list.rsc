# NetAtlas country list: FM
# Source: https://netatlas.negincloud.com/downloads/fm
# Data: https://netatlas.negincloud.com/json_lists/fm.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 5 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=FM]
/ip firewall address-list
:do { add address=43.248.156.0/22 list=FM} on-error={}
:do { add address=103.39.252.0/22 list=FM} on-error={}
:do { add address=103.166.208.0/23 list=FM} on-error={}
:do { add address=119.252.112.0/20 list=FM} on-error={}
:do { add address=124.109.8.0/21 list=FM} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=FM]
/ipv6 firewall address-list
:do { add address=2407:4800::/32 list=FM} on-error={}
:do { add address=2407:5c40::/32 list=FM} on-error={}
