# HD-004 — Network Share Access Denied

## Ticket Information

- Employee: Michael Brown
- Username: mbrown
- Department: Finance
- Category: Network Resources and Access Management
- Priority: Medium
- Status: Resolved
- Environment: Simulated Enterprise IT Lab

## Issue Description

The employee reported receiving an Access Denied error when attempting to access the Finance department's network share at \\DC01\Finance.

## Root Cause

The employee's Active Directory account was missing membership in the GG_Finance security group. The workstation initially displayed stale group membership information from an existing logon session.

## Troubleshooting and Resolution

1. Verified the employee's identity and workstation security group information.
2. Reproduced the Access Denied error.
3. Queried the Finance security group's membership on the domain controller.
4. Reviewed SMB share permissions.
5. Reviewed NTFS folder permissions.
6. Confirmed that the permissions were configured correctly.
7. Identified the employee's missing security group membership.
8. Restored membership in GG_Finance.
9. Refreshed the employee's authentication session.
10. Verified successful read and write access to the Finance network share.
11. Confirmed that unauthorized access to the IT department's network share remained restricted.

## Tools Used

- Active Directory Domain Services
- Windows PowerShell
- Windows Server 2025
- Windows 11 Enterprise
- SMB File Services
- NTFS Access Control Lists

## Diagnostic Commands
```powershell
Get-ADGroupMember -Identity GG_Finance |
    Select-Object Name, SamAccountName

Get-SmbShareAccess -Name Finance

(Get-Acl "C:\CompanyShares\Finance").Access |
    Select-Object IdentityReference, FileSystemRights, AccessControlType
```

## Resolution Command
```powershell
Add-ADGroupMember -Identity GG_Finance -Members mbrown
```

## Verification Commands

On workstation WS01:
```powershell
whoami /groups | Select-String "GG_Finance"

Set-Content -Path "\\DC01\Finance\AccessTest.txt" -Value "Finance department access restored" -ErrorAction Stop

Get-Content "\\DC01\Finance\AccessTest.txt"

Get-ChildItem "\\DC01\IT" -ErrorAction Stop
```

## Security Considerations

Access was restored through the appropriate departmental security group rather than granting excessive permissions or modifying the existing folder access controls. This maintained the principle of least privilege.

## Final Resolution

The employee successfully regained read and write access to the Finance network share. Access to unauthorized departmental resources remained restricted.

## Supporting evidence

Historical incident screenshots are not included in the supplied archive. This case study records the prior lab exercise.
