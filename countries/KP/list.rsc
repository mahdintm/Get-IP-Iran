# NetAtlas country list: KP
# Source: https://netatlas.negincloud.com/downloads/kp
# Data: https://netatlas.negincloud.com/json_lists/kp.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 1 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=KP]
/ip firewall address-list
:do { add address=175.45.176.0/22 list=KP} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
