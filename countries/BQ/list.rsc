# NetAtlas country list: BQ
# Source: https://netatlas.negincloud.com/downloads/bq
# Data: https://netatlas.negincloud.com/json_lists/bq.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 13 | IPv6 prefixes: 6
/ip firewall address-list remove [/ip firewall address-list find list=BQ]
/ip firewall address-list
:do { add address=138.185.208.0/22 list=BQ} on-error={}
:do { add address=143.0.32.0/22 list=BQ} on-error={}
:do { add address=161.0.80.0/20 list=BQ} on-error={}
:do { add address=186.159.96.0/20 list=BQ} on-error={}
:do { add address=190.2.176.0/22 list=BQ} on-error={}
:do { add address=190.4.64.0/20 list=BQ} on-error={}
:do { add address=190.97.112.0/21 list=BQ} on-error={}
:do { add address=190.107.248.0/21 list=BQ} on-error={}
:do { add address=190.123.16.0/22 list=BQ} on-error={}
:do { add address=193.17.35.0/24 list=BQ} on-error={}
:do { add address=200.6.144.0/21 list=BQ} on-error={}
:do { add address=200.71.248.0/21 list=BQ} on-error={}
:do { add address=200.107.84.0/22 list=BQ} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=BQ]
/ipv6 firewall address-list
:do { add address=2800:b00::/32 list=BQ} on-error={}
:do { add address=2803:1600::/32 list=BQ} on-error={}
:do { add address=2803:4900::/32 list=BQ} on-error={}
:do { add address=2803:a000::/32 list=BQ} on-error={}
:do { add address=2803:f640::/32 list=BQ} on-error={}
:do { add address=2a10:cdc0::/29 list=BQ} on-error={}
