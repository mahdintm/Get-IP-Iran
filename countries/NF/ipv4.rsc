# NetAtlas NF ipv4 | https://netatlas.negincloud.com/downloads/nf
/ip firewall address-list
remove [find list="nf_ipv4"]
add list="nf_ipv4" address=103.43.204.0/23
add list="nf_ipv4" address=203.142.221.0/24
