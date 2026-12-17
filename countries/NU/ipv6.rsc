# NetAtlas NU ipv6 | https://netatlas.negincloud.com/downloads/nu
/ipv6 firewall address-list
remove [find list="nu_ipv6"]
add list="nu_ipv6" address=2001:df0:8c::/48
add list="nu_ipv6" address=2402:1220::/32
