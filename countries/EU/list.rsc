# NetAtlas country list: EU
# Source: https://netatlas.negincloud.com/downloads/eu
# Data: https://netatlas.negincloud.com/json_lists/eu.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 8 | IPv6 prefixes: 0
/ip firewall address-list remove [/ip firewall address-list find list=EU]
/ip firewall address-list
:do { add address=138.199.64.0/20 list=EU} on-error={}
:do { add address=139.191.0.0/16 list=EU} on-error={}
:do { add address=145.218.0.0/16 list=EU} on-error={}
:do { add address=151.175.0.0/16 list=EU} on-error={}
:do { add address=192.84.203.0/24 list=EU} on-error={}
:do { add address=192.108.27.0/24 list=EU} on-error={}
:do { add address=192.108.28.0/23 list=EU} on-error={}
:do { add address=192.108.30.0/24 list=EU} on-error={}
# IPv6: no prefixes supplied; existing router entries are not removed.
