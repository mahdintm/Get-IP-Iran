# NetAtlas NR ipv6 | https://netatlas.negincloud.com/downloads/nr
/ipv6 firewall address-list
remove [find list="nr_ipv6"]
add list="nr_ipv6" address=2403:ae80::/32
add list="nr_ipv6" address=2403:f600::/32
