# Read-only basic domain diagnostics.
Import-Module ActiveDirectory -ErrorAction Stop
dcdiag /q
if ($LASTEXITCODE -ne 0) { Write-Warning "Review dcdiag output" }
Get-ADUser -Filter * -SearchBase 'OU=Apex Technologies,DC=corp,DC=example,DC=test' -Properties Department, LockedOut | Format-Table Name, Department, Enabled, LockedOut
Get-ADComputer -Filter * | Format-Table Name, Enabled
Resolve-DnsName -Name dc01.corp.example.test -Server 192.168.50.10 -Type A
Get-ADDefaultDomainPasswordPolicy | Format-List LockoutThreshold, LockoutDuration, LockoutObservationWindow
