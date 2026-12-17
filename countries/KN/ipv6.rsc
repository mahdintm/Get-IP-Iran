# NetAtlas KN ipv6 | https://netatlas.negincloud.com/downloads/kn
/ipv6 firewall address-list
remove [find list="kn_ipv6"]
add list="kn_ipv6" address=2602:f3fc::/36
add list="kn_ipv6" address=2602:fb78::/40
add list="kn_ipv6" address=2620:18:c000::/48
add list="kn_ipv6" address=2620:6b:2000::/48
add list="kn_ipv6" address=2a0e:ad80::/29
