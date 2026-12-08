# HD-002 — Account Lockout

- Employee: Michael Brown (`mbrown`), Finance
- Environment: Simulated enterprise IT lab
- Status: Resolved during lab exercise

## Incident and diagnosis

Five unsuccessful authentication attempts triggered the domain lockout policy (threshold 5, duration 15 minutes, observation window 15 minutes). The account was enabled but locked.

```powershell
Get-ADDefaultDomainPasswordPolicy | Select-Object LockoutThreshold, LockoutDuration, LockoutObservationWindow
Get-ADUser mbrown -Properties LockedOut, BadPwdCount | Select-Object Name, Enabled, LockedOut, BadPwdCount
```

## Resolution and verification

```powershell
Unlock-ADAccount -Identity mbrown
Get-ADUser mbrown -Properties LockedOut | Select-Object Name, Enabled, LockedOut
```

The account was unlocked and successful domain sign-in on WS01 was verified during the exercise. Historical incident screenshots are not included in the supplied archive.

## Supporting evidence

Historical incident screenshots are not included in the supplied archive. This case study records the prior lab exercise.
