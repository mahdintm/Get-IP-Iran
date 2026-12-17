# NetAtlas country list: YT
# Source: https://netatlas.negincloud.com/downloads/yt
# Data: https://netatlas.negincloud.com/json_lists/yt.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 1 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=YT]
/ip firewall address-list
:do { add address=41.242.116.0/22 list=YT} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
