# Network Architecture

The isolated VirtualBox internal network `Apex-Lab` connects DC01 and WS01. Both use static IPv4 addresses on 192.168.50.0/24, with DC01 providing DNS. No default gateway is configured.

| Host | IPv4 | DNS | Role |
|---|---|---|---|
| DC01 | 192.168.50.10 | 192.168.50.10 | AD DS, DNS, Group Policy, SMB |
| WS01 | 192.168.50.20 | 192.168.50.10 | Domain-joined Windows 11 workstation |


## Supporting evidence

### Network Architecture.drawio

![Network Architecture.drawio](Network-Architecture.drawio.png)
