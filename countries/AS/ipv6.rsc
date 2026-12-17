# NetAtlas AS ipv6 | https://netatlas.negincloud.com/downloads/as
/ipv6 firewall address-list
remove [find list="as_ipv6"]
add list="as_ipv6" address=2403:1e00::/32
add list="as_ipv6" address=2403:2140::/32
