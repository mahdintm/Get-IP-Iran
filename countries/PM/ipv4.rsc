# NetAtlas PM ipv4 | https://netatlas.negincloud.com/downloads/pm
/ip firewall address-list
remove [find list="pm_ipv4"]
add list="pm_ipv4" address=70.36.0.0/20
add list="pm_ipv4" address=142.202.130.0/23
