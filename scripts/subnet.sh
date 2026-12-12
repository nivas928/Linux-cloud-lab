!/bin/bash
python3 -c 'import ipaddress,sys;
n=ipaddress.ip_network(sys.argv[1], strict=False); 
h=n.num_addresses-2; 
print(n.network_address, n.broadcast_address, n.netmask, h)' "$1
