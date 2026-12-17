# NetAtlas country list: BI
# Source: https://netatlas.negincloud.com/downloads/bi
# Data: https://netatlas.negincloud.com/json_lists/bi.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 13 | IPv6 prefixes: 6
/ip firewall address-list remove [/ip firewall address-list find list=BI]
/ip firewall address-list
:do { add address=41.79.44.0/22 list=BI} on-error={}
:do { add address=41.79.224.0/22 list=BI} on-error={}
:do { add address=102.134.96.0/20 list=BI} on-error={}
:do { add address=102.201.28.0/24 list=BI} on-error={}
:do { add address=154.73.40.0/22 list=BI} on-error={}
:do { add address=154.73.104.0/22 list=BI} on-error={}
:do { add address=154.117.192.0/18 list=BI} on-error={}
:do { add address=154.119.0.0/19 list=BI} on-error={}
:do { add address=196.2.8.0/21 list=BI} on-error={}
:do { add address=196.13.223.0/24 list=BI} on-error={}
:do { add address=196.49.3.0/24 list=BI} on-error={}
:do { add address=196.223.36.0/24 list=BI} on-error={}
:do { add address=197.157.192.0/22 list=BI} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=BI]
/ipv6 firewall address-list
:do { add address=2001:43f8:990::/47 list=BI} on-error={}
:do { add address=2c0f:ef70::/32 list=BI} on-error={}
:do { add address=2c0f:f6a8::/32 list=BI} on-error={}
:do { add address=2c0f:f788::/32 list=BI} on-error={}
:do { add address=2c0f:f908::/32 list=BI} on-error={}
:do { add address=2c0f:fd78::/32 list=BI} on-error={}
