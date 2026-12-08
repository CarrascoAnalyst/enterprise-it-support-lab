# Active Directory Infrastructure

## Project Overview

Designed and implemented an Active Directory environment for Apex Technologies, a simulated enterprise with five departments and ten employee accounts.

## Domain Configuration

- Domain: corp.example.test
- NetBIOS name: CORP
- Domain controller: DC01
- Operating system: Windows Server 2025
- Domain controller IP: 192.168.50.10
- Services: Active Directory Domain Services and DNS

## Organizational Unit Structure

- Apex Technologies
  - IT
  - Human Resources
  - Finance
  - Sales
  - Operations
  - Workstations
  - Security Groups

## User Account Management

Created ten simulated employee accounts using Active Directory Users and Computers and PowerShell.

Implemented departmental account organization, temporary passwords, password resets, and mandatory password changes at initial logon.

## Security Groups

Created departmental security groups to implement role-based access control.

| Security Group | Department |
|---|---|
| GG_IT | Information Technology |
| GG_HR | Human Resources |
| GG_Finance | Finance |
| GG_Sales | Sales |
| GG_Operations | Operations |

## Domain Integration

Successfully joined a Windows 11 Enterprise workstation (WS01) to the domain and moved its computer object into the Workstations organizational unit.

Verified domain authentication using employee accounts.

## Account Administration

Performed simulated IT support tasks, including:

- Password resets
- Account lockout troubleshooting
- Account unlocking
- Account disabling
- Security group membership troubleshooting
- Departmental resource access restoration

## Skills Demonstrated

- Active Directory administration
- Identity and access management
- PowerShell automation
- Organizational unit management
- Role-based access control
- Windows domain integration
- Account lifecycle management
- Enterprise IT troubleshooting

## Supporting evidence

### 01 Organizational Units

![01 Organizational Units](01-Organizational-Units.png)

### 02 Employee Accounts

![02 Employee Accounts](02-Employee-Accounts.png)

### 03 Security Groups

![03 Security Groups](03-Security-Groups.png)

### 04 Domain Workstation

![04 Domain Workstation](04-Domain-Workstation.png)

### 05 Domain Authentication

![05 Domain Authentication](05-Domain-Authentication.png)
