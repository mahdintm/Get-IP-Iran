# NetAtlas country list: PM
# Source: https://netatlas.negincloud.com/downloads/pm
# Data: https://netatlas.negincloud.com/json_lists/pm.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=PM]
/ip firewall address-list
:do { add address=70.36.0.0/20 list=PM} on-error={}
:do { add address=142.202.130.0/23 list=PM} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=PM]
/ipv6 firewall address-list
:do { add address=2604:ca40::/32 list=PM} on-error={}
