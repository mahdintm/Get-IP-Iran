# NetAtlas AW ipv6 | https://netatlas.negincloud.com/downloads/aw
/ipv6 firewall address-list
remove [find list="aw_ipv6"]
add list="aw_ipv6" address=2800:ad0::/32
add list="aw_ipv6" address=2801:19:5800::/48
add list="aw_ipv6" address=2803:b640::/32
