# NetAtlas country list: CF
# Source: https://netatlas.negincloud.com/downloads/cf
# Data: https://netatlas.negincloud.com/json_lists/cf.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 6 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=CF]
/ip firewall address-list
:do { add address=41.78.120.0/22 list=CF} on-error={}
:do { add address=41.223.184.0/22 list=CF} on-error={}
:do { add address=102.201.32.0/22 list=CF} on-error={}
:do { add address=102.205.60.0/23 list=CF} on-error={}
:do { add address=169.239.96.0/22 list=CF} on-error={}
:do { add address=197.242.176.0/21 list=CF} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
