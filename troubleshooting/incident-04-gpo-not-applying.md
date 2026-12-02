# Incident 04: Group Policy Object (GPO) Not Applying

## 1. Issue Summary
The `Test-Sales-Restriction` Group Policy Object did not apply to `CORP\rahul.mishra` on `Client-01` (`DESKTOP-4RRQ0D7`), with `gpresult /r` reporting `N/A` under **Applied Group Policy Objects**[cite: 6, 7].

## 2. Environment
* **Domain:** `corp.local`[cite: 6]
* **Domain Controller / Policy Host:** `DC-01` (`DC01-WinServer2022`, `192.168.10.10`)[cite: 6]
* **Client Workstation:** `Client-01` (`DESKTOP-4RRQ0D7`, Windows 11)[cite: 6, 7]
* **Target OU & User:** `OU=Sales,DC=corp,DC=local`, `CORP\rahul.mishra` (`GRP-SALES`)[cite: 6, 7]
* **Test GPO:** `Test-Sales-Restriction`[cite: 6]

## 3. Root Cause
`Test-Sales-Restriction` was not linked to `OU=Sales,DC=corp,DC=local` (or lacked active link/security filtering for the target scope), preventing `Client-01` from applying the policy during Group Policy refresh[cite: 6, 7].

## 4. Diagnostic Steps
### GUI (`gpmc.msc`)
1. Open **Group Policy Management** (`gpmc.msc`) on `DC-01`.
2. Expand `Forest` → `Domains` → `corp.local` → `Sales` and inspect **Linked Group Policy Objects** and **Security Filtering** for `Test-Sales-Restriction`[cite: 6].

### Command Line / PowerShell
1. Force a Group Policy refresh on `Client-01` and display Resultant Set of Policy (RSoP) data:
   ```cmd
   gpupdate /force
   gpresult /r
   ```

*Screenshot:* [GPO Not Applied in gpresult Output](../screenshots/troubleshooting/incident-04-gpo-not-applied.png)[cite: 7]

## 5. Resolution
### GUI (`gpmc.msc`)
1. In `gpmc.msc` on `DC-01`, right-click the **Sales** OU, select **Link an Existing GPO...**, choose `Test-Sales-Restriction`, and click **OK**[cite: 6].
2. Confirm `Test-Sales-Restriction` has **Link Enabled** set to **Yes** and appropriate **Security Filtering** permissions.

### PowerShell
1. Link `Test-Sales-Restriction` to the `Sales` OU from PowerShell on `DC-01`:
   ```powershell
   New-GPLink -Name "Test-Sales-Restriction" -Target "OU=Sales,DC=corp,DC=local" -LinkEnabled Yes
   ```

## 6. Verification
1. Refresh policy and inspect `gpresult /r` on `Client-01`[cite: 6]:
   ```cmd
   gpupdate /force
   gpresult /r
   ```
2. Confirm `Test-Sales-Restriction` appears under **Applied Group Policy Objects** and was applied from `DC-01.corp.local`[cite: 6].

*Screenshot:* [GPO Applied Successfully in gpresult Output](../screenshots/troubleshooting/incident-04-gpo-applied.png)[cite: 6]
