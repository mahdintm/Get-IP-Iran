# NetAtlas TM ipv6 | https://netatlas.negincloud.com/downloads/tm
/ipv6 firewall address-list
remove [find list="tm_ipv6"]
add list="tm_ipv6" address=2001:7f8:165::/48
add list="tm_ipv6" address=2a05:2180::/29
add list="tm_ipv6" address=2a14:340::/29
