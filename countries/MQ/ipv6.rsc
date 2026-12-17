# NetAtlas MQ ipv6 | https://netatlas.negincloud.com/downloads/mq
/ipv6 firewall address-list
remove [find list="mq_ipv6"]
add list="mq_ipv6" address=2a02:7460::/32
add list="mq_ipv6" address=2a02:ccc0::/29
add list="mq_ipv6" address=2a03:5b20::/32
add list="mq_ipv6" address=2a03:e200::/32
add list="mq_ipv6" address=2a04:11c0::/29
add list="mq_ipv6" address=2a07:4c40::/29
