# NetAtlas GW ipv6 | https://netatlas.negincloud.com/downloads/gw
/ipv6 firewall address-list
remove [find list="gw_ipv6"]
add list="gw_ipv6" address=2001:43f8:1a50::/47
add list="gw_ipv6" address=2c0f:ec50::/32
add list="gw_ipv6" address=2c0f:f928::/32
