# NetAtlas GQ ipv6 | https://netatlas.negincloud.com/downloads/gq
/ipv6 firewall address-list
remove [find list="gq_ipv6"]
add list="gq_ipv6" address=2c0f:f180::/32
add list="gq_ipv6" address=2c0f:f840::/32
add list="gq_ipv6" address=2c0f:f8c0::/32
