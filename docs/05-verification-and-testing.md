# 05 — Verification and Testing

## Overview
Summarizes end-to-end validation across `DC01-WinServer2022` (`corp.local`) and `Client-01` (Windows 11) covering domain connectivity, DNS, Active Directory objects, `CorpShare` NTFS permissions, Group Policy drive mapping, and incident troubleshooting.

## Test Matrix (Expected vs. Actual Results)

| # | Test Case | Expected Result | Actual Result | Evidence / Notes |
| :--- | :--- | :--- | :--- | :--- |
| 01 | Internal network & DNS resolution (`corp.local`) | `Client-01` reaches `DC01` and resolves `corp.local` | Pass | Verified over `CorpLabNet` |
| 02 | Domain join & user sign-in | `Client-01` joins `corp.local`; domain user logs in | Pass | Verified on `Client-01` |
| 03 | Authorized folder access (`CorpShare`) | Authorized department user reads/writes allowed folder | Pass | `../screenshots/docs/corpshare-it-access-verified.png` |
| 04 | Unauthorized folder access (`CorpShare`) | Non-member is blocked from restricted folder | Pass | `../screenshots/docs/corpshare-access-denied.png` (`../troubleshooting/incident-02-folder-access-denied.md`) |
| 05 | Group Policy application & `Z:` drive map | `gpupdate /force` and `gpresult /r` apply drive `Z:` | Pass | `../screenshots/docs/gpo-linked-gpmc.png`, `../screenshots/docs/gpo-applied-gpresult.png`, `../screenshots/docs/gpo-mapped-drive-verified.png` |

## What Worked Cleanly
- Isolated `CorpLabNet` internal networking kept domain authentication, DNS, SMB sharing, and Group Policy traffic contained within the lab.
- Security-group-based NTFS permissions on `CorpShare` enforced access cleanly without assigning per-user permissions.
- Group Policy drive mapping (`Z:`) applied consistently on `Client-01` once linked and refreshed.

## Lab Limitations & Scope Notes
- Single-domain (`corp.local`), single-DC (`DC01-WinServer2022`), and single-client (`Client-01`) lab running on a 16 GB RAM host—no redundant DCs, multi-site replication, or high-availability clustering.
- Simulated enterprise environment for hands-on IT support and infrastructure practice rather than production hardening.

## Troubleshooting & Incident Reports
Detailed root-cause investigations and fixes are documented separately under `troubleshooting/`:
- `../troubleshooting/incident-01-account-lockout.md`
- `../troubleshooting/incident-02-folder-access-denied.md`
- `../troubleshooting/incident-03-dns-connectivity.md`
- `../troubleshooting/incident-04-gpo-not-applying.md`
- `../troubleshooting/incident-05-domain-join-failure.md`