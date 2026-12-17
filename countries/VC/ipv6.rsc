# NetAtlas VC ipv6 | https://netatlas.negincloud.com/downloads/vc
/ipv6 firewall address-list
remove [find list="vc_ipv6"]
add list="vc_ipv6" address=2001:505:141::/48
add list="vc_ipv6" address=2600:1e00::/28
add list="vc_ipv6" address=2602:fce4::/36
