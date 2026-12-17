# NetAtlas WS ipv6 | https://netatlas.negincloud.com/downloads/ws
/ipv6 firewall address-list
remove [find list="ws_ipv6"]
add list="ws_ipv6" address=2001:de8:8000::/48
add list="ws_ipv6" address=2001:df1:4c40::/48
add list="ws_ipv6" address=2001:df1:8780::/48
add list="ws_ipv6" address=2001:df7:500::/48
add list="ws_ipv6" address=2401:ae60::/32
add list="ws_ipv6" address=2402:ae80::/32
add list="ws_ipv6" address=2405:8c00::/32
add list="ws_ipv6" address=2407:2800::/32
