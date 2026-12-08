# Enterprise IT Infrastructure & Help Desk Lab

A hands-on Windows enterprise support lab built in VirtualBox for Apex Technologies, a fictional five-department organization. Designed to demonstrate practical IT support, identity administration, networking and troubleshooting skills.

## Project at a glance

| Infrastructure | Scope |
|---|---|
| Windows Server 2025 + Windows 11 Enterprise | 1 domain controller, 1 domain-joined workstation |
| Active Directory | 10 baseline employee accounts, 8 OUs, 5 departmental groups |
| Network services | Internal DNS, static IPv4, 5 SMB shares |
| Security | Group Policy, account lockout, NTFS and SMB access controls |
| IT support | 5 simulated help desk cases |
| Automation | 5 execution-tested PowerShell scripts |

## Architecture

![Isolated lab network](02-Network%20Architecture/Network-Architecture.drawio.png)

DC01 provides AD DS, DNS, Group Policy and file services to WS01 on the isolated 192.168.50.0/24 network.

## Explore the project

- [Project Overview](01-Project%20Overview/README.md)
- [Network Architecture](02-Network%20Architecture/README.md)
- [Active Directory](03-Active%20Directory/README.md)
- [Group Policy & Security](04-Group%20Policy%20%26%20Security/README.md)
- [File Sharing & NTFS Permissions](05-File%20Sharing%20%26%20NTFS%20Permissions/README.md)
- [Help Desk Tickets](06-Help%20Desk%20Tickets/README.md)
- [PowerShell Scripts](07-PowerShell%20Scripts/README.md)

## Selected outcomes

- Verified domain authentication, workstation policy application and departmental access restrictions.
- Resolved simulated password, lockout, offboarding, file access and DNS incidents.
- Tested PowerShell onboarding, password reset, account unlock, permission auditing and domain diagnostics.
- Improved onboarding to reject duplicate usernames and invalid departments, and demonstrated rollback after a rejected password.
- Investigated domain health log errors; targeted diagnostics and workstation authentication succeeded. The underlying recurring KDC event was not conclusively resolved.

## Scope and limitations

This is a personal learning lab, not production employment experience. All employee identities and incidents are fictional. Ten employees represent the baseline design; temporary accounts were added during testing and final cleanup was not verified. Some historical ticket screenshots are unavailable; the case studies document the exercises, and later script tests provide separate evidence.
