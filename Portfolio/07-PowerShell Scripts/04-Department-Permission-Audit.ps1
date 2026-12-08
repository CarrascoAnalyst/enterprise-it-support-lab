# Read-only SMB and NTFS permission audit.
$Root = 'C:\CompanyShares'
if (-not (Test-Path $Root)) { throw "Missing $Root" }
Get-SmbShare | Where-Object { $_.Path -like "$Root\*" } | ForEach-Object {
    Write-Host "`nShare: $($_.Name)"
    Get-SmbShareAccess -Name $_.Name | Format-Table AccountName, AccessControlType, AccessRight
}
Get-ChildItem $Root -Directory | ForEach-Object {
    Write-Host "`nFolder: $($_.Name)"
    (Get-Acl $_.FullName).Access | Format-Table IdentityReference, FileSystemRights, AccessControlType
}
