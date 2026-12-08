# HD-001 — Password Reset

## Ticket Information

- Employee: Sarah Chen
- Username: schen
- Department: IT
- Category: Account Management
- Priority: Medium
- Status: Resolved
- Environment: Simulated Enterprise IT Lab

## Issue Description

The employee was unable to access her domain account and required a password reset.

## Troubleshooting and Resolution

1. Located the employee's account in Active Directory.
2. Verified that the account was enabled.
3. Reset the account password using PowerShell.
4. Required the employee to change the temporary password at the next logon.
5. Verified successful domain authentication from workstation WS01.

## Tools Used

- Active Directory Domain Services
- Windows Server 2025
- Windows PowerShell
- Windows 11 Enterprise

## Resolution Commands
```powershell
Set-ADAccountPassword -Identity schen -Reset -NewPassword (Read-Host "Enter temporary password" -AsSecureString)

Set-ADUser -Identity schen -ChangePasswordAtLogon $true

Get-ADUser -Identity schen -Properties pwdLastSet |
    Select-Object Name, Enabled, pwdLastSet
```

## Verification

The employee successfully signed into WS01 using her domain account. The logon server was confirmed as DC01.

## Final Resolution

Domain account access was restored successfully.

## Supporting evidence

Historical incident screenshots are not included in the supplied archive. This case study records the prior lab exercise.
