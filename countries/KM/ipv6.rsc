# NetAtlas KM ipv6 | https://netatlas.negincloud.com/downloads/km
/ipv6 firewall address-list
remove [find list="km_ipv6"]
add list="km_ipv6" address=2c0f:f2c8::/32
add list="km_ipv6" address=2c0f:f560::/32
