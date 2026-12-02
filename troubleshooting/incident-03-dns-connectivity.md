# Incident 03: DNS Connectivity Failure

## 1. Issue Summary
On `Client-01`, internal Active Directory domain resolution (`corp.local`) failed when `nslookup corp.local` queried an external DNS server (`8.8.8.8`), returning *"No response from server."*[cite: 8]

## 2. Environment
* **Domain:** `corp.local`[cite: 8, 9]
* **Domain Controller / DNS Server:** `DC-01` (`DC01-WinServer2022`, `192.168.10.10`)[cite: 9]
* **Client Workstation:** `Client-01` (Windows 11)[cite: 8, 9]
* **Signed-In Test Account:** `CORP\rahul.mishra`[cite: 8, 9]

## 3. Root Cause
`Client-01`'s IPv4 DNS configuration was pointing to an external DNS server (`8.8.8.8`) instead of the domain controller (`192.168.10.10`), preventing resolution of internal Active Directory DNS records for `corp.local`[cite: 8, 9].

## 4. Diagnostic Steps
### GUI (`ncpa.cpl`)
1. Open **Network Connections** (`ncpa.cpl`) on `Client-01`.
2. Right-click the active network adapter, select **Properties**, open **Internet Protocol Version 4 (TCP/IPv4)** → **Properties**, and inspect the **Preferred DNS server** entry.

### Command Line / PowerShell
1. Query `corp.local` using `nslookup` to verify which DNS server answers and whether lookup succeeds[cite: 8, 9]:
   ```cmd
   nslookup corp.local
   ```
2. Inspect the current DNS server configuration on the client adapter in PowerShell:
   ```powershell
   Get-DnsClientServerAddress -AddressFamily IPv4
   ```

*Screenshot:* [DNS Lookup Failure on Client-01](../screenshots/troubleshooting/incident-03-dns-error.png)[cite: 8]

## 5. Resolution
### GUI (`ncpa.cpl`)
1. On `Client-01`, open **ncpa.cpl** → adapter **Properties** → **Internet Protocol Version 4 (TCP/IPv4)** → **Properties**.
2. Set **Preferred DNS server** to `192.168.10.10` and click **OK**[cite: 9].

### PowerShell
1. Update the IPv4 DNS server address on the active interface to `192.168.10.10`[cite: 9]:
   ```powershell
   Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses "192.168.10.10"
   ```

## 6. Verification
1. Flush the DNS resolver cache and run `nslookup corp.local` to confirm resolution via `192.168.10.10`[cite: 9]:
   ```cmd
   ipconfig /flushdns
   nslookup corp.local
   ```
2. *(Optional)* Verify name resolution in PowerShell:
   ```powershell
   Resolve-DnsName -Name "corp.local"
   ```

*Screenshot:* [DNS Cache Flushed and corp.local Resolved](../screenshots/troubleshooting/incident-03-dns-resolved.png)[cite: 9]