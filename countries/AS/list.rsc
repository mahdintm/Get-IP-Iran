# NetAtlas country list: AS
# Source: https://netatlas.negincloud.com/downloads/as
# Data: https://netatlas.negincloud.com/json_lists/as.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 2
/ip firewall address-list remove [/ip firewall address-list find list=AS]
/ip firewall address-list
:do { add address=103.117.168.0/22 list=AS} on-error={}
:do { add address=202.70.112.0/20 list=AS} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=AS]
/ipv6 firewall address-list
:do { add address=2403:1e00::/32 list=AS} on-error={}
:do { add address=2403:2140::/32 list=AS} on-error={}
