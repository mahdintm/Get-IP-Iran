# NetAtlas TV ipv6 | https://netatlas.negincloud.com/downloads/tv
/ipv6 firewall address-list
remove [find list="tv_ipv6"]
add list="tv_ipv6" address=2400:3500::/32
add list="tv_ipv6" address=2401:c720::/32
