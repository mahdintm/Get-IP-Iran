# NetAtlas CV ipv6 | https://netatlas.negincloud.com/downloads/cv
/ipv6 firewall address-list
remove [find list="cv_ipv6"]
add list="cv_ipv6" address=2001:43f8:16c0::/47
add list="cv_ipv6" address=2001:43fc:1000::/48
add list="cv_ipv6" address=2001:43fd:5000::/48
add list="cv_ipv6" address=2c0f:f420::/32
add list="cv_ipv6" address=2c0f:f438::/32
add list="cv_ipv6" address=2c0f:f498::/32
