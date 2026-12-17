# NetAtlas country list: GP
# Source: https://netatlas.negincloud.com/downloads/gp
# Data: https://netatlas.negincloud.com/json_lists/gp.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 16 | IPv6 prefixes: 5
/ip firewall address-list remove [/ip firewall address-list find list=GP]
/ip firewall address-list
:do { add address=5.187.96.0/19 list=GP} on-error={}
:do { add address=46.238.128.0/18 list=GP} on-error={}
:do { add address=93.121.128.0/17 list=GP} on-error={}
:do { add address=95.138.0.0/17 list=GP} on-error={}
:do { add address=104.250.0.0/19 list=GP} on-error={}
:do { add address=107.191.208.0/20 list=GP} on-error={}
:do { add address=162.12.217.0/24 list=GP} on-error={}
:do { add address=185.29.48.0/22 list=GP} on-error={}
:do { add address=193.218.114.0/24 list=GP} on-error={}
:do { add address=199.91.160.0/22 list=GP} on-error={}
:do { add address=207.90.254.0/23 list=GP} on-error={}
:do { add address=208.72.228.0/22 list=GP} on-error={}
:do { add address=208.79.96.0/22 list=GP} on-error={}
:do { add address=208.94.168.0/22 list=GP} on-error={}
:do { add address=213.16.0.0/19 list=GP} on-error={}
:do { add address=213.188.160.0/19 list=GP} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=GP]
/ipv6 firewall address-list
:do { add address=2602:faf8::/40 list=GP} on-error={}
:do { add address=2604:1800::/32 list=GP} on-error={}
:do { add address=2605:adc0::/32 list=GP} on-error={}
:do { add address=2606:3180::/32 list=GP} on-error={}
:do { add address=2a02:1390::/29 list=GP} on-error={}
