# NetAtlas WF ipv4 | https://netatlas.negincloud.com/downloads/wf
/ip firewall address-list
remove [find list="wf_ipv4"]
add list="wf_ipv4" address=27.125.192.0/22
add list="wf_ipv4" address=103.235.110.0/23
add list="wf_ipv4" address=117.20.32.0/21
