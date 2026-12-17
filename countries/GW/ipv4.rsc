# NetAtlas GW ipv4 | https://netatlas.negincloud.com/downloads/gw
/ip firewall address-list
remove [find list="gw_ipv4"]
add list="gw_ipv4" address=102.201.160.0/22
add list="gw_ipv4" address=102.219.174.0/23
add list="gw_ipv4" address=154.73.60.0/22
add list="gw_ipv4" address=196.49.130.0/24
add list="gw_ipv4" address=196.60.172.0/24
add list="gw_ipv4" address=197.214.80.0/20
