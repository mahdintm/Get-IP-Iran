# NetAtlas AS ipv4 | https://netatlas.negincloud.com/downloads/as
/ip firewall address-list
remove [find list="as_ipv4"]
add list="as_ipv4" address=103.117.168.0/22
add list="as_ipv4" address=202.70.112.0/20
