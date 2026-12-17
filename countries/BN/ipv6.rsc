# NetAtlas BN ipv6 | https://netatlas.negincloud.com/downloads/bn
/ipv6 firewall address-list
remove [find list="bn_ipv6"]
add list="bn_ipv6" address=2001:df1:ba00::/48
add list="bn_ipv6" address=2001:df1:f800::/48
add list="bn_ipv6" address=2001:df2:8000::/48
add list="bn_ipv6" address=2001:df5:4800::/48
add list="bn_ipv6" address=2001:df6:1a80::/48
add list="bn_ipv6" address=2400:9400::/32
add list="bn_ipv6" address=2402:7d60::/32
add list="bn_ipv6" address=2404:8980::/32
add list="bn_ipv6" address=2405:1700::/32
add list="bn_ipv6" address=2406:7800::/31
