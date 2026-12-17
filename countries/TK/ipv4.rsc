# NetAtlas TK ipv4 | https://netatlas.negincloud.com/downloads/tk
/ip firewall address-list
remove [find list="tk_ipv4"]
add list="tk_ipv4" address=27.96.24.0/21
add list="tk_ipv4" address=194.0.38.0/23
add list="tk_ipv4" address=194.0.40.0/23
