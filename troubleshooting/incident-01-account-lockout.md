# Incident 01: Domain User Account Lockout

## 1. Issue Summary
A Sales department user (`priya.verma`) was unable to sign in to `Client-01` (`DESKTOP-4RRQ0D7`), receiving the Windows sign-in error: *"The referenced account is currently locked out and may not be logged on to."*[cite: 8]

## 2. Environment
* **Domain:** `corp.local`[cite: 1]
* **Domain Controller:** `DC01-WinServer2022` (`192.168.10.10`)
* **Client Workstation:** `Client-01` (`DESKTOP-4RRQ0D7`, Windows 11)[cite: 8]
* **Affected Account:** `CORP\priya.verma` (`OU=Sales,DC=corp,DC=local`)

## 3. Root Cause
The Default Domain Password Policy enforces an **Account Lockout Threshold** of `3` invalid logon attempts within a `15`-minute observation window. Exceeding three consecutive failed password attempts triggered an automatic 15-minute lockout on `priya.verma`.

## 4. Diagnostic Steps
### GUI (`dsa.msc` / Event Viewer)
1. Open **Active Directory Users and Computers** (`dsa.msc`) on `DC01-WinServer2022`.
2. Navigate to `corp.local` → **Sales**, right-click **priya verma**, and open **Properties** → **Account** tab to check whether *"Unlock account"* is active[cite: 2, 10].
3. *(Optional)* Check **Event Viewer** → **Windows Logs** → **Security** for **Event ID 4740** to identify the source workstation (`DESKTOP-4RRQ0D7`) that triggered the lockout[cite: 8].

### PowerShell
1. List all currently locked-out domain accounts[cite: 10]:
   ```powershell
   Search-ADAccount -LockedOut | Select-Object Name, SamAccountName, LockedOut
   ```
2. Inspect the lockout state and bad password count for the specific user[cite: 10]:
   ```powershell
   Get-ADUser -Identity "priya.verma" -Properties LockedOut, BadPwdCount, LockoutTime | Select-Object Name, SamAccountName, LockedOut, BadPwdCount
   ```

*Screenshot:* [Account Lockout Error on Client-01](../screenshots/troubleshooting/incident-01-lockout-error.png)

## 5. Resolution
### GUI (`dsa.msc`)
1. Open `dsa.msc` on `DC01-WinServer2022` and locate `priya verma` inside the **Sales** OU[cite: 2, 10].
2. Open **Properties** → **Account** tab, check **Unlock account**, and click **OK**.

### PowerShell
1. Unlock the account on `DC01-WinServer2022`[cite: 10]:
   ```powershell
   Unlock-ADAccount -Identity "priya.verma"
   ```

## 6. Verification
1. Confirm `LockedOut` returns `False` in PowerShell[cite: 10]:
   ```powershell
   Get-ADUser -Identity "priya.verma" -Properties LockedOut | Select-Object Name, SamAccountName, LockedOut
   ```
2. Sign in to `Client-01` as `CORP\priya.verma` using valid credentials and confirm desktop access succeeds.

*Screenshot:* [Account Unlocked Verification](../screenshots/troubleshooting/incident-01-account-unlocked.png)[cite: 10]