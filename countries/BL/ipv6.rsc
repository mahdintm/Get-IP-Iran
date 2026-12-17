# NetAtlas BL ipv6 | https://netatlas.negincloud.com/downloads/bl
/ipv6 firewall address-list
remove [find list="bl_ipv6"]
add list="bl_ipv6" address=2001:504:111::/48
add list="bl_ipv6" address=2602:fb77::/48
add list="bl_ipv6" address=2602:fc69::/36
