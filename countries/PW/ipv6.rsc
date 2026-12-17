# NetAtlas PW ipv6 | https://netatlas.negincloud.com/downloads/pw
/ipv6 firewall address-list
remove [find list="pw_ipv6"]
add list="pw_ipv6" address=2001:67c:ec8::/48
add list="pw_ipv6" address=2401:6e0::/32
add list="pw_ipv6" address=2404:7800::/32
