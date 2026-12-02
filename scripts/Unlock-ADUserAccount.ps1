<#
.SYNOPSIS
    Checks and unlocks a locked Active Directory user account.
.DESCRIPTION
    Queries the target user's lockout status, unlocks the account if locked,
    and verifies that LockedOut is set to False.
.EXAMPLE
    .\Unlock-ADUserAccount.ps1 -Identity "priya.verma"
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [string]$Identity
)

try {
    $userBefore = Get-ADUser -Identity $Identity -Properties LockedOut, BadPwdCount -ErrorAction Stop
    Write-Output "User        : $($userBefore.SamAccountName)"
    Write-Output "LockedOut   : $($userBefore.LockedOut)"
    Write-Output "BadPwdCount : $($userBefore.BadPwdCount)"

    if ($userBefore.LockedOut) {
        Unlock-ADAccount -Identity $Identity -ErrorAction Stop
        Write-Output "Action      : Account unlocked."
    }
    else {
        Write-Output "Action      : Account was not locked."
    }

    $userAfter = Get-ADUser -Identity $Identity -Properties LockedOut -ErrorAction Stop
    Write-Output "Verified    : LockedOut = $($userAfter.LockedOut)"
}
catch {
    Write-Error "Failed to process account '$Identity': $($_.Exception.Message)"
}