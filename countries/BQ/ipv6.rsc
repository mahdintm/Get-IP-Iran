# NetAtlas BQ ipv6 | https://netatlas.negincloud.com/downloads/bq
/ipv6 firewall address-list
remove [find list="bq_ipv6"]
add list="bq_ipv6" address=2800:b00::/32
add list="bq_ipv6" address=2803:1600::/32
add list="bq_ipv6" address=2803:4900::/32
add list="bq_ipv6" address=2803:a000::/32
add list="bq_ipv6" address=2803:f640::/32
add list="bq_ipv6" address=2a10:cdc0::/29
