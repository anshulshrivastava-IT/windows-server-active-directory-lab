# 02 — Active Directory Implementation

## Overview
This document covers the installation and configuration of Active Directory Domain Services (AD DS) for the `corp.local` domain on `DC01-WinServer2022`, organization of Organizational Units (OUs), security groups, user accounts, domain joining for `Client-01`, and account administration tasks.

## AD DS Role Installation & Domain Promotion
- Installed the **Active Directory Domain Services (AD DS)** and **DNS** server roles on `DC01-WinServer2022` (referenced as `DC-01` or `DC01`).
- Promoted the server to a Domain Controller for `corp.local` with IP `192.168.10.10` (confirm via `ipconfig /all` if needed) and configured DNS for `corp.local` name resolution.
- Used VirtualBox `CorpLabNet` internal networking so domain authentication, DNS, Group Policy, and SMB file sharing operate over the isolated lab segment.

## Organizational Units (OUs) & Security Groups
- **Organizational Units (`dsa.msc`):**
  - `Admin`
  - `HR`
  - `IT`
  - `Sales`
- **Department Security Groups:**
  - `GRP-HR`
  - `GRP-IT`
  - `GRP-SALES`

## User Accounts & Membership
- Configured domain users across department OUs and security groups, including `Rohan sharma` (`rohan.sharma`), `Pooja Mehta`, `Neha Gupta`, `Priya Verma`, and `Rahul Mishra` (verify active accounts in `dsa.msc` before finalizing).
- Verified group membership and applied policy state using `gpresult /r` (`../screenshots/docs/gpo-applied-gpresult.png`).

## Domain Joining `Client-01`
- Pointed `Client-01` (Windows 11) DNS to `DC01` (`corp.local`) and joined `Client-01` to the domain.
- Signed in with a domain account on `Client-01` and verified policy and drive mapping (`../screenshots/docs/gpo-mapped-drive-verified.png`).

## Account Management (Password Resets & Account Unlocking)
- **Password Resets:** Performed in `dsa.msc` via **Reset Password** on the target user object.
- **Account Unlocking:** Performed in `dsa.msc` under **User Properties → Account → Unlock account** when invalid sign-in attempts lock a domain user (detailed in `../troubleshooting/incident-01-account-lockout.md`).