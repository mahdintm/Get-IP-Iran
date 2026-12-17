# NetAtlas country list: IO
# Source: https://netatlas.negincloud.com/downloads/io
# Data: https://netatlas.negincloud.com/json_lists/io.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=IO]
/ip firewall address-list
:do { add address=202.44.112.0/22 list=IO} on-error={}
:do { add address=203.83.48.0/21 list=IO} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=IO]
/ipv6 firewall address-list
:do { add address=2401:a440::/32 list=IO} on-error={}
