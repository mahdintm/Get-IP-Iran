# NetAtlas country list: FK
# Source: https://netatlas.negincloud.com/downloads/fk
# Data: https://netatlas.negincloud.com/json_lists/fk.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 7 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=FK]
/ip firewall address-list
:do { add address=80.73.208.0/20 list=FK} on-error={}
:do { add address=91.232.129.0/24 list=FK} on-error={}
:do { add address=91.232.198.0/24 list=FK} on-error={}
:do { add address=91.232.208.0/24 list=FK} on-error={}
:do { add address=91.232.235.0/24 list=FK} on-error={}
:do { add address=185.87.144.0/22 list=FK} on-error={}
:do { add address=185.244.12.0/22 list=FK} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
