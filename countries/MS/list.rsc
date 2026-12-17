# NetAtlas country list: MS
# Source: https://netatlas.negincloud.com/downloads/ms
# Data: https://netatlas.negincloud.com/json_lists/ms.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 2 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=MS]
/ip firewall address-list
:do { add address=199.7.90.0/24 list=MS} on-error={}
:do { add address=208.90.112.0/22 list=MS} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
