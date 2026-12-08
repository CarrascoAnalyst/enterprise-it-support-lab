# Diagnose and unlock an enabled domain account.
Import-Module ActiveDirectory -ErrorAction Stop
$Username = Read-Host "Enter employee username"
try {
    $User = Get-ADUser -Identity $Username -Properties LockedOut, BadPwdCount -ErrorAction Stop
    $User | Select-Object Name, Enabled, LockedOut, BadPwdCount
    if (-not $User.Enabled) { Write-Warning "Account disabled"; return }
    if ($User.LockedOut) { Unlock-ADAccount -Identity $Username -ErrorAction Stop }
    Get-ADUser -Identity $Username -Properties LockedOut | Select-Object Name, Enabled, LockedOut
} catch { throw }
