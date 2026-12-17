# NetAtlas AD ipv6 | https://netatlas.negincloud.com/downloads/ad
/ipv6 firewall address-list
remove [find list="ad_ipv6"]
add list="ad_ipv6" address=2a01:fb00::/29
add list="ad_ipv6" address=2a02:8060::/31
