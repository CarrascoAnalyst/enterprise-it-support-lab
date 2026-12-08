# File Sharing and NTFS Permissions

## Overview

A centralized file-sharing system was implemented within the Apex Technologies simulated enterprise environment using Windows Server 2025, SMB file sharing, NTFS permissions, and Active Directory security groups.

The objective was to provide employees with access to their departmental resources while restricting unauthorized access to other departments.

## Environment

| Component | Configuration |
|---|---|
| File Server | DC01 |
| Domain | corp.example.test |
| Client Workstation | WS01 |
| File Storage | C:\CompanyShares |
| File Sharing Protocol | SMB |
| Access Control | Active Directory Security Groups |
| File System Permissions | NTFS |

## Departmental File Shares

| Department | Security Group | Network Share |
|---|---|---|
| IT | GG_IT | \\DC01\IT |
| Human Resources | GG_HR | \\DC01\Human Resources |
| Finance | GG_Finance | \\DC01\Finance |
| Sales | GG_Sales | \\DC01\Sales |
| Operations | GG_Operations | \\DC01\Operations |

## Role-Based Access Control

Access to departmental resources was managed through Active Directory security groups instead of assigning permissions directly to individual employees.

This approach simplifies access management, employee onboarding, offboarding, and departmental transfers.

## NTFS Permissions

Permission inheritance was disabled on departmental folders, and access control entries were configured to restrict access to authorized security groups.

| Security Principal | Permission |
|---|---|
| SYSTEM | Full Control |
| BUILTIN\Administrators | Full Control |
| Corresponding Departmental Security Group | Modify |

## SMB Share Permissions

| Security Principal | Permission |
|---|---|
| Administrators | Full Control |
| Corresponding Departmental Security Group | Change |

Both SMB and NTFS permissions were configured to enforce departmental access restrictions.

## Permission Verification

The departmental shares were verified using PowerShell:
```powershell id="7pg42n"

Get-SmbShare |
    Where-Object {$_.Path -like "C:\CompanyShares\\*"} |
    Select-Object Name, Path
```

SMB permissions were inspected using:
```powershell id="g4vb3n"

Get-SmbShareAccess -Name IT
```

NTFS permissions were inspected using:
```powershell id="k9m2vf"

(Get-Acl "C:\CompanyShares\IT").Access |
    Select-Object IdentityReference, FileSystemRights, AccessControlType
```

## Authorized Access Testing

James Mitchell, a member of GG_IT, signed into workstation WS01 using his domain account.

The following commands verified security group membership and read/write access:
```powershell id="n8c4sw"

whoami

whoami /groups | Select-String "GG_IT"

Set-Content -Path "\\DC01\IT\AccessTest.txt" -Value "IT department access verified" -ErrorAction Stop

Get-Content "\\DC01\IT\AccessTest.txt"
```

Result: Successful read and write access to the IT departmental share.

## Unauthorized Access Testing

The same employee attempted to access the Finance departmental share:
```powershell id="f3q7md"

Get-ChildItem "\\DC01\Finance" -ErrorAction Stop
```

Result: Access Denied.

This demonstrated that membership in one departmental security group did not automatically grant access to another department's resources.

## Troubleshooting Exercise

A simulated network share access incident was performed by removing a Finance employee from the GG_Finance security group.

The issue was diagnosed through security group membership, SMB permissions, and NTFS permission inspection.

Access was successfully restored by correcting the employee's security group membership without granting unnecessary permissions.

See HD-004 — Network Share Access Denied for the complete troubleshooting case study.

## Security Principles Demonstrated

- Role-based access control
- Principle of least privilege
- Departmental resource isolation
- Centralized access management
- Security group-based permission assignment
- Authorized and unauthorized access testing

## Skills Demonstrated

- Windows Server file services
- SMB share administration
- NTFS permission management
- Active Directory security groups
- PowerShell administration
- Access control troubleshooting
- Network resource management

## Conclusion

A centralized departmental file-sharing environment was successfully implemented. Authorized access and unauthorized access restrictions were tested from a domain-joined workstation, demonstrating practical Windows enterprise resource administration.

## Supporting evidence

### 01 Departmental Shares

![01 Departmental Shares](01-Departmental-Shares.png)

### 02 NTFS Permissions

![02 NTFS Permissions](02-NTFS-Permissions.png)

### 03 SMB Share Permissions

[View supporting screenshot: 03 SMB Share Permissions](03-SMB-Share-Permissions.png)

### 04 Authorized Access

![04 Authorized Access](04-Authorized-Access.png)

### 05 Unauthorized Access Denied

![05 Unauthorized Access Denied](05-Unauthorized-Access-Denied.png)

### 06A Departmental Permission Audit

[View supporting screenshot: 06A Departmental Permission Audit](06A-Departmental-Permission-Audit.png)

### 06B Departmental Permission Audit

[View supporting screenshot: 06B Departmental Permission Audit](06B-Departmental-Permission-Audit.png)
