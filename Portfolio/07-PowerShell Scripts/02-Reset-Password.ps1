
<#
.SYNOPSIS
    Resets an Active Directory user password.

.DESCRIPTION
    Assigns a temporary password and requires
    a password change at the next logon.
#>

Import-Module ActiveDirectory -ErrorAction Stop

$Username = Read-Host "Enter employee username"

try {
    $User = Get-ADUser -Identity $Username -ErrorAction Stop

    if (-not $User.Enabled) {
        Write-Warning "Account is disabled. Review before proceeding."
        return
    }

    $Password = Read-Host "Enter temporary password" -AsSecureString

    Set-ADAccountPassword `
        -Identity $Username `
        -Reset `
        -NewPassword $Password `
        -ErrorAction Stop

    Set-ADUser `
        -Identity $Username `
        -ChangePasswordAtLogon $true `
        -ErrorAction Stop

    Write-Host "Password reset successfully." -ForegroundColor Green

    Get-ADUser -Identity $Username -Properties pwdLastSet |
        Select-Object Name, Enabled, pwdLastSet
}
catch {
    Write-Warning "Password reset failed: $($_.Exception.Message)"
}
