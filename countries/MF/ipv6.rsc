# NetAtlas MF ipv6 | https://netatlas.negincloud.com/downloads/mf
/ipv6 firewall address-list
remove [find list="mf_ipv6"]
add list="mf_ipv6" address=2602:fb4a::/40
add list="mf_ipv6" address=2602:fb4b::/40
add list="mf_ipv6" address=2602:ff07::/36
add list="mf_ipv6" address=2604:25e0::/32
