# NetAtlas TK ipv6 | https://netatlas.negincloud.com/downloads/tk
/ipv6 firewall address-list
remove [find list="tk_ipv6"]
add list="tk_ipv6" address=2001:678:50::/48
add list="tk_ipv6" address=2001:678:54::/48
add list="tk_ipv6" address=2001:678:58::/48
add list="tk_ipv6" address=2001:678:5c::/48
add list="tk_ipv6" address=2402:7200::/32
