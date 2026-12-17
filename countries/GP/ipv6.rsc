# NetAtlas GP ipv6 | https://netatlas.negincloud.com/downloads/gp
/ipv6 firewall address-list
remove [find list="gp_ipv6"]
add list="gp_ipv6" address=2602:faf8::/40
add list="gp_ipv6" address=2604:1800::/32
add list="gp_ipv6" address=2605:adc0::/32
add list="gp_ipv6" address=2606:3180::/32
add list="gp_ipv6" address=2a02:1390::/29
