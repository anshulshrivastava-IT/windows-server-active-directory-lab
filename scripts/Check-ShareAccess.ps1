<#
.SYNOPSIS
    Checks AD group membership, SMB share permissions, and NTFS folder permissions.
.DESCRIPTION
    Inspects a domain user's group memberships and checks access rights for a
    specified SMB share and/or local folder path.
.EXAMPLE
    .\Check-ShareAccess.ps1 -UserName "rahul.mishra" -GroupName "GRP-SALES" -ShareName "CorpShare" -FolderPath "C:\CorpShare\Sales"
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [string]$UserName,

    [string]$GroupName,

    [string]$ShareName,

    [string]$FolderPath
)

try {
    $user = Get-ADUser -Identity $UserName -ErrorAction Stop
    $groups = Get-ADPrincipalGroupMembership -Identity $UserName -ErrorAction Stop

    Write-Output "=== User & Group Membership ==="
    Write-Output "User    : $($user.SamAccountName) ($($user.Name))"
    Write-Output "Groups  : $(($groups | Select-Object -ExpandProperty Name) -join ', ')"

    if ($GroupName) {
        $isMember = $groups.Name -contains $GroupName
        Write-Output "In '$GroupName' : $isMember"
    }

    if ($ShareName) {
        Write-Output ""
        Write-Output "=== SMB Share Permissions ($ShareName) ==="
        Get-SmbShareAccess -Name $ShareName -ErrorAction Stop |
            Format-Table AccountName, AccessControlType, AccessRight -AutoSize
    }

    if ($FolderPath) {
        Write-Output ""
        Write-Output "=== NTFS Folder Permissions ($FolderPath) ==="
        (Get-Acl -Path $FolderPath -ErrorAction Stop).Access |
            Select-Object IdentityReference, FileSystemRights, AccessControlType, IsInherited |
            Format-Table IdentityReference, FileSystemRights, AccessControlType, IsInherited -AutoSize
    }
}
catch {
    Write-Error "Check-ShareAccess failed: $($_.Exception.Message)"
}