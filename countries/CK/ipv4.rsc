# NetAtlas CK ipv4 | https://netatlas.negincloud.com/downloads/ck
/ip firewall address-list
remove [find list="ck_ipv4"]
add list="ck_ipv4" address=116.199.200.0/23
add list="ck_ipv4" address=202.65.32.0/19
