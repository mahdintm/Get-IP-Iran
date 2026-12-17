# NetAtlas MS ipv4 | https://netatlas.negincloud.com/downloads/ms
/ip firewall address-list
remove [find list="ms_ipv4"]
add list="ms_ipv4" address=199.7.90.0/24
add list="ms_ipv4" address=208.90.112.0/22
