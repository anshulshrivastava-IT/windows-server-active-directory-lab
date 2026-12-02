# Windows Server 2022 Active Directory Incident Troubleshooting Lab

A hands-on Active Directory administration and incident troubleshooting lab built in Oracle VirtualBox for the `corp.local` domain. The repository documents five simulated IT support incidents using step-by-step runbooks, before-and-after screenshots, PowerShell scripts, and architecture/topology assets.

## Lab Environment

* **Domain & NetBIOS:** `corp.local` (`CORP`, `Windows2016Domain` functional level)
* **Domain Controller (`DC-01`):** Windows Server 2022 (`DC-01.corp.local`, IP `192.168.10.10`) running AD DS and DNS Server
* **Workstation (`Client-01`):** Windows 11 (`DESKTOP-4RRQ0D7`, `192.168.10.x` subnet) joined to `corp.local`
* **Virtualization:** Oracle VirtualBox (`C:\windows-server-active-directory-lab`)[cite: 11, 12, 13, 14]

## Active Directory Structure (`corp.local`)

* **`OU=Sales`:** Users `Rahul Mishra` (`rahul.mishra`) and `Priya Verma` (`priya.verma`), security group `GRP-SALES` (Global, Security), and GPO `Test-Sales-Restriction`
* **`OU=HR`:** Users `Pooja Mehta` (`pooja.mehta`) and `Neha Gupta` (`neha.gupta`), security group `GRP-HR` (Global, Security)
* **`OU=IT`:** User `Rohan Sharma` (`rohan.sharma`), security group `GRP-IT` (Global, Security), and mapped drive GPO `Map-CorpShare-Drive` verified via `gpresult` (RSoP)
* **`OU=Admin`:** Administrative user `Ansh Admin` (`ansh.admin`)[cite: 11, 12, 13, 14, 15]

## Repository Structure

```text
windows-server-active-directory-lab/
├── assets/
│   ├── network-topology.png
│   └── ad-structure.png
├── docs/
│   └── lab-overview.md
├── scripts/
│   ├── Unlock-ADUserAccount.ps1
│   └── Check-ShareAccess.ps1
├── screenshots/
│   └── troubleshooting/
│       ├── incident-05-domain-join-error.png
│       └── incident-05-domain-join-success.png
├── troubleshooting/
│   ├── incident-01-account-lockout.md
│   ├── incident-02-shared-folder-access.md
│   ├── incident-03-group-policy-drive-mapping.md
│   ├── incident-04-dns-resolution-failure.md
│   └── incident-05-domain-join-failure.md
├── .gitignore
└── README.md
```

## Automation Scripts

* `scripts/Unlock-ADUserAccount.ps1` — Checks and unlocks locked Active Directory user accounts.
* `scripts/Check-ShareAccess.ps1` — Inspects network share connectivity and access.

## Presentation & Documentation

* Presentation brief prepared for Gamma AI: `Windows_Server_Active_Directory_Lab_Gamma_Presentation_Brief.docx`[cite: 16].