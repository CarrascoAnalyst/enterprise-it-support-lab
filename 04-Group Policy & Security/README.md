# Group Policy and Security Configuration

## Overview

Group Policy was implemented within the Apex Technologies simulated enterprise environment to centrally manage workstation security and domain account protection.

## Environment

| Component | Configuration |
|---|---|
| Domain | corp.example.test |
| Domain Controller | DC01 |
| Client Workstation | WS01 |
| Server Operating System | Windows Server 2025 |
| Client Operating System | Windows 11 Enterprise |
| Management Tool | Group Policy Management Console |

## Workstation Security Policy

A dedicated Group Policy Object was created to enforce workstation security settings.

- GPO Name: GPO_Workstation_Security
- Linked Organizational Unit: Workstations
- Target Computer: WS01
- Policy Type: Computer Configuration

### Automatic Workstation Lock

The workstation inactivity limit was configured to automatically lock inactive user sessions.

Policy location:

Computer Configuration > Policies > Windows Settings > Security Settings > Local Policies > Security Options

| Setting | Configured Value |
|---|---|
| Interactive logon: Machine inactivity limit | 300 seconds |
| Inactivity timeout | 5 minutes |

### Security Objective

Reduce the risk of unauthorized access to unattended workstations by automatically locking inactive sessions.

## Domain Account Lockout Policy

The domain account lockout policy was configured to protect user accounts against repeated unsuccessful authentication attempts.

| Policy | Configured Value |
|---|---|
| Account lockout threshold | 5 invalid attempts |
| Account lockout duration | 15 minutes |
| Reset account lockout counter after | 15 minutes |

The account lockout policy was configured at the domain level rather than within the workstation-specific GPO.

## Policy Verification

Group Policy application was verified from workstation WS01 using the following command:
```powershell
gpresult /r /scope computer
```

The results confirmed that GPO_Workstation_Security was applied to the domain-joined workstation.

The inactivity timeout can also be verified through the Windows registry:
```powershell
Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" -Name InactivityTimeoutSecs
```

The expected inactivity timeout value is 300 seconds.

The domain account lockout configuration was verified using:
```powershell
Get-ADDefaultDomainPasswordPolicy |
    Select-Object LockoutThreshold, LockoutDuration, LockoutObservationWindow
```

## Practical Testing

The account lockout policy was tested through a simulated help desk incident involving five unsuccessful authentication attempts.

The affected account was successfully unlocked, and domain authentication was restored.

See HD-002 — Account Lockout for the troubleshooting case study.

## Skills Demonstrated

- Group Policy administration
- Organizational Unit targeting
- Centralized workstation security
- Domain account lockout configuration
- Group Policy troubleshooting
- PowerShell-based policy verification
- Windows registry inspection

## Conclusion

Centralized security policies were configured within the simulated enterprise environment to improve workstation security and protect domain accounts. Policy application and account lockout functionality were tested using a domain-joined Windows workstation.

## Supporting evidence

### 01 Workstation GPO

![01 Workstation GPO](01-Workstation-GP0.png)

### 02 Inactivity Policy

![02 Inactivity Policy](02-Inactivity-Policy.png)

### 03 Applied Group Policy

![03 Applied Group Policy](03-Applied-Group-Policy.png)

### 04 Registry Verification

[View supporting screenshot: 04 Registry Verification](04-Registry-Verification.png)

### 05 Account Lockout Policy

![05 Account Lockout Policy](05-Account-Lockdown-Policy.png)
