# HD-005 — DNS Resolution Failure

## Ticket Information

- Employee: Michael Brown
- Username: mbrown
- Department: Finance
- Affected workstation: WS01
- Category: Network Connectivity and DNS
- Priority: Medium
- Status: Resolved
- Environment: Simulated Enterprise IT Lab

## Issue Description

The employee reported difficulty connecting to company network resources using the domain controller's hostname.

## Root Cause

The workstation was intentionally configured with an incorrect DNS server address to simulate a network troubleshooting incident.

- Incorrect DNS server: 192.168.50.99
- Correct DNS server: 192.168.50.10

Basic IP connectivity remained functional, but DNS queries failed.

## Troubleshooting and Resolution

1. Established a working network baseline before introducing the simulated fault.
2. Verified connectivity to the domain controller using its IP address.
3. Tested DNS resolution using nslookup.
4. Identified DNS request timeouts.
5. Verified SMB connectivity using TCP port 445.
6. Reviewed the workstation's network configuration using ipconfig.
7. Identified the incorrect DNS server address.
8. Restored the correct DNS server configuration.
9. Cleared the workstation's DNS cache.
10. Verified successful hostname resolution and SMB connectivity.

## Tools Used

- Windows PowerShell
- Windows Server 2025
- Windows 11 Enterprise
- TCP/IP networking
- DNS
- ICMP
- SMB

## Diagnostic Commands
```powershell
ping 192.168.50.10

nslookup dc01.corp.example.test.

Test-NetConnection 192.168.50.10 -Port 445

ipconfig /all
```

## Resolution Commands
```powershell
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 192.168.50.10

ipconfig /flushdns
```

## Verification Commands
```powershell
nslookup dc01.corp.example.test.

Test-NetConnection dc01.corp.example.test -Port 445

Get-DnsClientServerAddress -InterfaceAlias "Ethernet" -AddressFamily IPv4
```

## Verification Results

| Diagnostic Test | Result |
|---|---|
| IP connectivity | Successful |
| DNS resolution | 192.168.50.10 |
| SMB TCP port 445 | Successful |
| DNS configuration | Corrected |
| DNS cache | Successfully cleared |

## Final Resolution

Restored the workstation's correct DNS configuration and verified successful hostname resolution and network service connectivity.

The exercise demonstrated that a DNS resolution failure does not necessarily indicate a physical network or server connectivity problem.

## Supporting evidence

Historical incident screenshots are not included in the supplied archive. This case study records the prior lab exercise.
