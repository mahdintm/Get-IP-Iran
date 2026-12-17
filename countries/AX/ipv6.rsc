# NetAtlas AX ipv6 | https://netatlas.negincloud.com/downloads/ax
/ipv6 firewall address-list
remove [find list="ax_ipv6"]
add list="ax_ipv6" address=2a04:e100::/29
add list="ax_ipv6" address=2a0d:79c0::/32
