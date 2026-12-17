# NetAtlas country list: ER
# Source: https://netatlas.negincloud.com/downloads/er
# Data: https://netatlas.negincloud.com/json_lists/er.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 1 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=ER]
/ip firewall address-list
:do { add address=196.200.96.0/20 list=ER} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
