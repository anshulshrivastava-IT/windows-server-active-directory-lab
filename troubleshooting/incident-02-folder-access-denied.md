# Incident 02: Shared Folder Access Denied

## 1. Issue Summary
A Sales department user (`rahul.mishra`) was unable to open `\\DC-01\CorpShare\Sales` from `Client-01` (`DESKTOP-4RRQ0D7`), receiving the Windows Network Error: *"Windows cannot access `\\DC-01\CorpShare\Sales` — You do not have permission to access `\\DC-01\CorpShare\Sales`."*[cite: 6]

## 2. Environment
* **Domain:** `corp.local`
* **Domain Controller / File Host:** `DC-01` (`DC01-WinServer2022`, `192.168.10.10`)[cite: 6, 7]
* **Client Workstation:** `Client-01` (`DESKTOP-4RRQ0D7`, Windows 11)[cite: 6]
* **Affected Account & Group:** `CORP\rahul.mishra` (`OU=Sales,DC=corp,DC=local`) and `GRP-SALES`[cite: 7]
* **Target Resource:** `\\DC-01\CorpShare\Sales`[cite: 6, 8]

## 3. Root Cause
`rahul.mishra` was missing from the `GRP-SALES` security group, which grants access to the Sales folder under `CorpShare`. Without membership in `GRP-SALES`, Windows denied access when `rahul.mishra` attempted to browse `\\DC-01\CorpShare\Sales`[cite: 6, 7, 8].

## 4. Diagnostic Steps
### GUI (`dsa.msc` / File Explorer)
1. Open **Active Directory Users and Computers** (`dsa.msc`) on `DC-01`, open `GRP-SALES`, and check the **Members** tab to see if `rahul mishra` is listed[cite: 7].
2. On `Client-01`, open **File Explorer** and attempt to open `\\DC-01\CorpShare\Sales` while signed in as `rahul.mishra` to confirm the permission error[cite: 6].

### PowerShell
1. Check current members of `GRP-SALES`[cite: 7]:
   ```powershell
   Get-ADGroupMember -Identity "GRP-SALES" | Select-Object Name, SamAccountName
   ```
2. Inspect `rahul.mishra`'s current group memberships:
   ```powershell
   Get-ADPrincipalGroupMembership -Identity "rahul.mishra" | Select-Object Name
   ```
3. *(Optional)* Run the companion diagnostic script [Check-ShareAccess.ps1](../scripts/Check-ShareAccess.ps1) to inspect group membership, SMB share access, and NTFS permissions in one run.

*Screenshot:* [Shared Folder Access Denied on Client-01](../screenshots/troubleshooting/incident-02-access-denied.png)[cite: 6]

## 5. Resolution
### GUI (`dsa.msc`)
1. Open `dsa.msc` on `DC-01`, open **GRP-SALES** → **Members** tab, click **Add**, select **Rahul Mishra**, and click **OK**[cite: 7].

### PowerShell
1. Add `rahul.mishra` back to `GRP-SALES` on `DC-01`[cite: 7]:
   ```powershell
   Add-ADGroupMember -Identity "GRP-SALES" -Members "rahul.mishra"
   ```

## 6. Verification
1. Confirm `rahul.mishra` appears in `GRP-SALES` using PowerShell[cite: 7]:
   ```powershell
   Get-ADGroupMember -Identity "GRP-SALES" | Select-Object Name, SamAccountName
   ```
   *Screenshot:* [GRP-SALES Membership Restored in PowerShell](../screenshots/troubleshooting/incident-02-access-restored.png)[cite: 7]
2. Sign out and back in as `rahul.mishra` on `Client-01` so the updated group token is active, then open `\\DC-01\CorpShare\Sales` in File Explorer to confirm folder access works[cite: 6, 8].
   *Screenshot:* [Sales Folder Accessed Successfully](../screenshots/troubleshooting/incident-02-folder-accessed.png)[cite: 8]