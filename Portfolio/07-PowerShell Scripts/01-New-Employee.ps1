
<#
.SYNOPSIS
    Creates a new departmental Active Directory user.

.DESCRIPTION
    Automates employee onboarding within the
    Apex Technologies enterprise IT lab.

    Includes input validation, duplicate account detection,
    departmental group assignment, and failure recovery.

.NOTES
    Environment: Windows Server 2025
    Domain: corp.example.test
    Requires: Active Directory PowerShell module
    Version: 2.0
#>

Import-Module ActiveDirectory -ErrorAction Stop

$Departments = @{
    "IT"              = "GG_IT"
    "Human Resources" = "GG_HR"
    "Finance"         = "GG_Finance"
    "Sales"           = "GG_Sales"
    "Operations"      = "GG_Operations"
}

$FirstName = (Read-Host "Enter first name").Trim()
$LastName = (Read-Host "Enter last name").Trim()
$Username = (Read-Host "Enter username").Trim()
$Department = (Read-Host "Enter department").Trim()

# Validate required input
if (-not $FirstName -or -not $LastName -or -not $Username) {
    Write-Warning "All employee fields are required."
    return
}

# Validate username format
if ($Username -notmatch '^[a-zA-Z0-9._-]{1,20}$') {
    Write-Warning "Invalid username format."
    return
}

# Validate department
if (-not $Departments.ContainsKey($Department)) {
    Write-Warning "Invalid department."
    return
}

$OU = "OU=$Department,OU=Apex Technologies,DC=corp,DC=example,DC=test"
$Group = $Departments[$Department]
$CreatedUser = $null

try {
    # Check for an existing account
    $ExistingUser = Get-ADUser -Filter {
        SamAccountName -eq $Username
    } -ErrorAction Stop

    if ($ExistingUser) {
        Write-Warning "Username '$Username' already exists."
        Write-Host "No changes were made."
        return
    }

    # Verify OU and security group
    Get-ADOrganizationalUnit -Identity $OU -ErrorAction Stop |
        Out-Null

    Get-ADGroup -Identity $Group -ErrorAction Stop |
        Out-Null

    $Password = Read-Host "Enter temporary password" -AsSecureString

    # Create the account in a disabled state
    $CreatedUser = New-ADUser `
        -Name "$FirstName $LastName" `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@corp.example.test" `
        -Department $Department `
        -Path $OU `
        -Enabled $false `
        -PassThru `
        -ErrorAction Stop

    # Configure the password
    Set-ADAccountPassword `
        -Identity $CreatedUser.ObjectGUID `
        -Reset `
        -NewPassword $Password `
        -ErrorAction Stop

    # Assign departmental security group
    Add-ADGroupMember `
        -Identity $Group `
        -Members $CreatedUser.ObjectGUID `
        -ErrorAction Stop

    # Require password change at next login
    Set-ADUser `
        -Identity $CreatedUser.ObjectGUID `
        -ChangePasswordAtLogon $true `
        -ErrorAction Stop

    # Enable the fully configured account
    Enable-ADAccount `
        -Identity $CreatedUser.ObjectGUID `
        -ErrorAction Stop

    # Verify final account configuration
    $VerifiedUser = Get-ADUser `
        -Identity $CreatedUser.ObjectGUID `
        -Properties Department, pwdLastSet `
        -ErrorAction Stop

    $Membership = Get-ADPrincipalGroupMembership `
        -Identity $CreatedUser.ObjectGUID `
        -ErrorAction Stop

    if (-not $VerifiedUser.Enabled -or
        $VerifiedUser.pwdLastSet -ne 0 -or
        $Group -notin $Membership.Name) {
        throw "Final account verification failed."
    }

    Write-Host "`nEmployee created successfully." -ForegroundColor Green

    $VerifiedUser |
        Select-Object Name, SamAccountName, Department,
                      Enabled, pwdLastSet |
        Format-Table -AutoSize

    Write-Host "Security group membership:" -ForegroundColor Cyan

    $Membership |
        Select-Object Name |
        Format-Table -AutoSize
}
catch {
    Write-Warning "Onboarding failed: $($_.Exception.Message)"

    # Roll back only the account created by this execution
    if ($null -ne $CreatedUser) {
        try {
            Disable-ADAccount `
                -Identity $CreatedUser.ObjectGUID `
                -ErrorAction Stop

            Remove-ADUser `
                -Identity $CreatedUser.ObjectGUID `
                -Confirm:$false `
                -ErrorAction Stop

            Write-Warning "Incomplete account removed successfully."
        }
        catch {
            Write-Warning "Automatic cleanup failed."
            Write-Warning "Manual administrator review is required."
        }
    }
}
