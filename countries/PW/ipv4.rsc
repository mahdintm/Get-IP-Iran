# NetAtlas PW ipv4 | https://netatlas.negincloud.com/downloads/pw
/ip firewall address-list
remove [find list="pw_ipv4"]
add list="pw_ipv4" address=103.30.248.0/22
add list="pw_ipv4" address=103.159.28.0/23
add list="pw_ipv4" address=103.251.132.0/23
add list="pw_ipv4" address=202.124.224.0/20
