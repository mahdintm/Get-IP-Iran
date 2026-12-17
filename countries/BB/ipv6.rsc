# NetAtlas BB ipv6 | https://netatlas.negincloud.com/downloads/bb
/ipv6 firewall address-list
remove [find list="bb_ipv6"]
add list="bb_ipv6" address=2600:8400::/28
add list="bb_ipv6" address=2602:fe45::/36
add list="bb_ipv6" address=2604:a180::/32
add list="bb_ipv6" address=2620:11c:1000::/40
