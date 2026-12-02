# Incident 05: Domain Join and Domain Controller Discovery Failure

## 1. Issue Summary
A client workstation (`Client-01`, `DESKTOP-4RRQ0D7`) could not locate an Active Directory Domain Controller for `corp.local` (`Status = 1355 0x54b ERROR_NO_SUCH_DOMAIN`) due to an incorrect DNS server configuration[cite: 6, 7].

## 2. Environment
* **Domain:** `corp.local`[cite: 7]
* **Domain Controller / DNS Server:** `DC-01` (`192.168.10.10`)
* **Client Workstation:** `Client-01` (`DESKTOP-4RRQ0D7`, Windows 11)[cite: 7]

## 3. Root Cause
`Client-01` pointed to an external DNS server (`8.8.8.8`) instead of the authoritative internal DNS server on `DC-01` (`192.168.10.10`), preventing SRV record and Domain Controller discovery for `corp.local`[cite: 6].

## 4. Diagnostic Steps
### GUI (`ncpa.cpl`)
1. Open **Network Connections** (`ncpa.cpl`) on `Client-01`.
2. Right-click the active network adapter, select **Properties**, open **Internet Protocol Version 4 (TCP/IPv4)** → **Properties**, and check the **Preferred DNS server** address.

### Command Line / PowerShell
1. Force a Domain Controller discovery check in Command Prompt:
   ```cmd
   nltest /dsgetdc:corp.local /force
   ```

*Screenshot:* [Domain Controller Discovery Failure in nltest Output](../screenshots/troubleshooting/incident-05-domain-join-error.png)[cite: 6]

## 5. Resolution
### GUI (`ncpa.cpl`)
1. In **Internet Protocol Version 4 (TCP/IPv4) Properties** on `Client-01`, set **Preferred DNS server** to `192.168.10.10` and click **OK**.

### Command Line / PowerShell
1. Flush the resolver cache and re-test DC discovery in Command Prompt:
   ```cmd
   ipconfig /flushdns
   nltest /dsgetdc:corp.local /force
   ```

## 6. Verification
1. Verify the computer-to-domain secure channel and domain membership in PowerShell:
   ```powershell
   Test-ComputerSecureChannel -Verbose
   Get-ComputerInfo | Select-Object CsName, CsDomain, CsPartOfDomain
   ```
2. Confirm `Test-ComputerSecureChannel` reports a healthy secure channel to `corp.local` (`True`) and `Get-ComputerInfo` shows `CsDomain : corp.local` and `CsPartOfDomain : True`[cite: 7].

*Screenshot:* [Domain Secure Channel and Membership Verified](../screenshots/troubleshooting/incident-05-domain-join-success.png)[cite: 7]