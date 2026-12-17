# NetAtlas AQ ipv4 | https://netatlas.negincloud.com/downloads/aq
/ip firewall address-list
remove [find list="aq_ipv4"]
add list="aq_ipv4" address=23.154.160.0/24
add list="aq_ipv4" address=131.143.220.0/23
add list="aq_ipv4" address=209.127.204.0/24
