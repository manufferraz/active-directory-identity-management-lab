
Import-Module ActiveDirectory

$Output = "C:\ADLab-Export"
New-Item -ItemType Directory -Path $Output -Force | Out-Null

# 1. Users
Get-ADUser -Filter * -Properties Enabled, Department, MemberOf |
    Select-Object Name, SamAccountName, Enabled, Department,
        @{Name="Groups";Expression={
            ($_.MemberOf | ForEach-Object {
                (Get-ADGroup $_).Name
            }) -join "; "
        }} |
    Export-Csv "$Output\Users.csv" -NoTypeInformation -Encoding UTF8

# 2. Groups and memberships
Get-ADGroup -Filter * | ForEach-Object {
    $Group = $_
    $Members = Get-ADGroupMember -Identity $Group -ErrorAction SilentlyContinue

    [PSCustomObject]@{
        GroupName = $Group.Name
        GroupScope = $Group.GroupScope
        GroupCategory = $Group.GroupCategory
        Members = ($Members.Name -join "; ")
    }
} | Export-Csv "$Output\Groups.csv" -NoTypeInformation -Encoding UTF8

# 3. Organizational Units
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName |
    Export-Csv "$Output\OUs.csv" -NoTypeInformation -Encoding UTF8

# 4. NTFS permissions
$Departments = "Finance", "HR", "IT", "Sales"

$AclResults = foreach ($Department in $Departments) {
    $Path = "C:\CompanyData\$Department"

    if (Test-Path $Path) {
        $Acl = Get-Acl $Path

        foreach ($Access in $Acl.Access) {
            [PSCustomObject]@{
                Department = $Department
                Path = $Path
                Identity = $Access.IdentityReference
                Rights = $Access.FileSystemRights
                AccessType = $Access.AccessControlType
                Inherited = $Access.IsInherited
            }
        }
    }
}

$AclResults | Export-Csv "$Output\NTFS_Permissions.csv" -NoTypeInformation -Encoding UTF8

# 5. Shared folders
Get-SmbShare |
    Where-Object { $_.Name -in $Departments } |
    Select-Object Name, Path, Description |
    Export-Csv "$Output\Shares.csv" -NoTypeInformation -Encoding UTF8

Write-Host "Inventory completed successfully. Files saved in $Output" -ForegroundColor Green
