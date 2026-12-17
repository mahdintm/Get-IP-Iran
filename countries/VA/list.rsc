# NetAtlas country list: VA
# Source: https://netatlas.negincloud.com/downloads/va
# Data: https://netatlas.negincloud.com/json_lists/va.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 4 | IPv6 prefixes: 3
/ip firewall address-list remove [/ip firewall address-list find list=VA]
/ip firewall address-list
:do { add address=185.17.220.0/22 list=VA} on-error={}
:do { add address=185.152.68.0/22 list=VA} on-error={}
:do { add address=193.43.102.0/23 list=VA} on-error={}
:do { add address=212.77.0.0/19 list=VA} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=VA]
/ipv6 firewall address-list
:do { add address=2a01:b8::/29 list=VA} on-error={}
:do { add address=2a04:640::/29 list=VA} on-error={}
:do { add address=2a07:8100::/29 list=VA} on-error={}
