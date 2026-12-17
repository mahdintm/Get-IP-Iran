# NetAtlas country list: ST
# Source: https://netatlas.negincloud.com/downloads/st
# Data: https://netatlas.negincloud.com/json_lists/st.json
# Managed by netatlas-country-ip-lists | NeginCloud / NetAtlas
# IPv4 prefixes: 5 | IPv6 prefixes: 1
/ip firewall address-list remove [/ip firewall address-list find list=ST]
/ip firewall address-list
:do { add address=102.201.20.0/22 list=ST} on-error={}
:do { add address=102.202.92.0/22 list=ST} on-error={}
:do { add address=102.206.44.0/22 list=ST} on-error={}
:do { add address=154.72.12.0/22 list=ST} on-error={}
:do { add address=197.159.160.0/19 list=ST} on-error={}
/ipv6 firewall address-list remove [/ipv6 firewall address-list find list=ST]
/ipv6 firewall address-list
:do { add address=2c0f:fa88::/32 list=ST} on-error={}
