# NetAtlas LC ipv6 | https://netatlas.negincloud.com/downloads/lc
/ipv6 firewall address-list
remove [find list="lc_ipv6"]
add list="lc_ipv6" address=2001:505:150::/48
add list="lc_ipv6" address=2600:7c00::/28
add list="lc_ipv6" address=2606:3c80::/32
add list="lc_ipv6" address=2606:5dc0::/32
