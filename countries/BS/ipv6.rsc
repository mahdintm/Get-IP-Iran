# NetAtlas BS ipv6 | https://netatlas.negincloud.com/downloads/bs
/ipv6 firewall address-list
remove [find list="bs_ipv6"]
add list="bs_ipv6" address=2602:80a:5000::/40
add list="bs_ipv6" address=2602:fc27::/36
add list="bs_ipv6" address=2607:300::/32
add list="bs_ipv6" address=2607:fe68::/32
add list="bs_ipv6" address=2610:180::/32
add list="bs_ipv6" address=2620:cf:2000::/48
