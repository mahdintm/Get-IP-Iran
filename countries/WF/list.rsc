# NetAtlas country list: WF
# Source: https://netatlas.negincloud.com/downloads/wf
# Data: https://netatlas.negincloud.com/json_lists/wf.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 3 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=WF]
/ip firewall address-list
:do { add address=27.125.192.0/22 list=WF} on-error={}
:do { add address=103.235.110.0/23 list=WF} on-error={}
:do { add address=117.20.32.0/21 list=WF} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=WF]
/ipv6 firewall address-list
:do { add address=2406:2540::/32 list=WF} on-error={}
