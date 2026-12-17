# NetAtlas PF ipv6 | https://netatlas.negincloud.com/downloads/pf
/ipv6 firewall address-list
remove [find list="pf_ipv6"]
add list="pf_ipv6" address=2001:de8:16::/48
add list="pf_ipv6" address=2001:df6:8080::/48
add list="pf_ipv6" address=2400:5f00::/32
add list="pf_ipv6" address=2401:dc80::/32
add list="pf_ipv6" address=2402:6d00::/32
add list="pf_ipv6" address=2403:7cc0::/32
add list="pf_ipv6" address=2405:cc00::/32
