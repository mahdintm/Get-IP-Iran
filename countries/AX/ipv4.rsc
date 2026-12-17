# NetAtlas AX ipv4 | https://netatlas.negincloud.com/downloads/ax
/ip firewall address-list
remove [find list="ax_ipv4"]
add list="ax_ipv4" address=91.210.154.0/24
add list="ax_ipv4" address=185.84.30.0/23
add list="ax_ipv4" address=217.29.224.0/20
