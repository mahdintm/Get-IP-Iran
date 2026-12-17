# NetAtlas CK ipv6 | https://netatlas.negincloud.com/downloads/ck
/ipv6 firewall address-list
remove [find list="ck_ipv6"]
add list="ck_ipv6" address=2401:4d20::/32
add list="ck_ipv6" address=2407:5800::/32
