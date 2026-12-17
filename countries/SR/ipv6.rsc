# NetAtlas SR ipv6 | https://netatlas.negincloud.com/downloads/sr
/ipv6 firewall address-list
remove [find list="sr_ipv6"]
add list="sr_ipv6" address=2801:109::/44
add list="sr_ipv6" address=2803:a10::/32
add list="sr_ipv6" address=2803:6e00::/32
add list="sr_ipv6" address=2803:a200::/32
add list="sr_ipv6" address=2803:ff40::/32
