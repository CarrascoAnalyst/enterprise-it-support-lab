# PowerShell Administration

Five scripts were execution-tested on DC01. Account changes require appropriate privileges and authorization; use disposable lab accounts. Scripts 04 and 05 are read-only.

| Script | Observed result | Evidence |
|---|---|---|
| [Onboarding V2](01-New-Employee.ps1) | Successful Finance account creation; duplicate, invalid department and weak-password rollback tests passed. | [Screenshot](Testing%20Evidence/03E-Onboarding-V2-Success.png) |
| [Password reset](02-Reset-Password.ps1) | Reset and subsequent WS01 login verified. | [Screenshot](Testing%20Evidence/04A-Password-Reset-Success.png) |
| [Account unlock](03-Unlock-Account.ps1) | LockedOut changed from True to False. | [Screenshot](Testing%20Evidence/05-Account-Unlock-Success.png) |
| [Permission audit](04-Department-Permission-Audit.ps1) | SMB and NTFS permissions enumerated for five departments. | [Screenshot](Testing%20Evidence/02A-Permission-Audit-SMB.png) |
| [Health check](05-Domain-Health-Check.ps1) | Executed with SystemLog findings; targeted follow-up tests passed. | [Screenshot](Testing%20Evidence/01A-Domain-Health-Check.png) |

## Selected evidence

### Onboarding V2 — validation and rollback

![Duplicate, department and password validation](Testing%20Evidence/03D-Onboarding-Error-Handling.png)

### Onboarding V2 — successful creation

![Finance employee created with correct group](Testing%20Evidence/03E-Onboarding-V2-Success.png)

### Account unlock

![Account locked before and unlocked after execution](Testing%20Evidence/05-Account-Unlock-Success.png)

## Domain health investigation

The health check reported unexpected shutdown and KDC events in SystemLog. Advertising, Services, SYSVOL and NetLogons tests passed; Kerberos tickets and the workstation secure channel were verified. These results establish working authentication at the time of testing, not resolution of the underlying KDC event.

## Limitations

Rollback succeeded in the tested weak-password scenario; other failures may require manual cleanup. V2 output confirms Finance group membership and enabled status, but a separate OU verification and final temporary-account cleanup were not captured. The unlock screenshot verifies directory state; a subsequent sign-in was not separately confirmed.

[Full testing evidence index](Testing%20Evidence/README.md)
