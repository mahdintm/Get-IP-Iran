# NetAtlas country list: TV
# Source: https://netatlas.negincloud.com/downloads/tv
# Data: https://netatlas.negincloud.com/json_lists/tv.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 1 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=TV]
/ip firewall address-list
:do { add address=202.2.96.0/19 list=TV} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=TV]
/ipv6 firewall address-list
:do { add address=2400:3500::/32 list=TV} on-error={}
:do { add address=2401:c720::/32 list=TV} on-error={}
