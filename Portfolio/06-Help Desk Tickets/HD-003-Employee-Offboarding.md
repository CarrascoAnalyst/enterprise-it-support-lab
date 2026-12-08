# HD-003 — Employee Offboarding

## Ticket Information

- Employee: David Garcia
- Username: dgarcia
- Department: Sales
- Category: Identity and Access Management
- Priority: High
- Status: Resolved
- Environment: Simulated Enterprise IT Lab

## Issue Description

The IT department received a simulated employee termination request requiring the former employee's domain access to be revoked.

## Objective

Prevent future domain authentication while preserving the employee's Active Directory account for administrative and auditing purposes.

## Troubleshooting and Resolution

1. Located the employee's account in Active Directory.
2. Identified the account username and department.
3. Disabled the employee's domain account.
4. Retained the account instead of permanently deleting it.
5. Verified that the account was disabled using PowerShell.

## Tools Used

- Active Directory Domain Services
- Active Directory Users and Computers
- Windows Server 2025
- Windows PowerShell

## Resolution Command
```powershell
Disable-ADAccount -Identity dgarcia
```

## Verification Command
```powershell
Get-ADUser -Identity dgarcia -Properties Department |
    Select-Object Name, SamAccountName, Department, Enabled
```

## Expected Account Status

- Name: David Garcia
- Username: dgarcia
- Department: Sales
- Enabled: False

## Security Considerations

Disabling an account prevents new domain authentication while preserving its directory record. In a production environment, additional offboarding procedures would include revoking active sessions, reviewing group memberships, recovering company equipment, and removing access to third-party applications.

## Final Resolution

The employee's Active Directory account was successfully disabled and retained for administrative purposes.

## Supporting evidence

![HD-003A-Account-Disabled](HD-003A-Account-Disabled.png)

![HD-003B-ADUC-Verification](HD-003B-ADUC-Verification.png)
