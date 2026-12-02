# 03 — File Sharing and Permissions

## Overview
This document details how the centralized network share (`CorpShare`) is configured on `DC01-WinServer2022` (`corp.local`) and secured using share permissions, subfolder NTFS permissions, and department security groups (`GRP-HR`, `GRP-IT`, `GRP-SALES`).

## Shared Folder & Share Permissions
- Created the `CorpShare` directory on `DC01-WinServer2022` (accessed over the network as `\\DC-01\CorpShare` and mapped via Group Policy to drive `Z:`).
- Configured share-level permissions broadly (such as `Authenticated Users`) so NTFS permissions on the folder tree govern exact access without blocking legitimate domain users at the share layer.

## NTFS Permissions & Group-Based Access Control
- Organized department folders under `CorpShare` (including `HR`, `IT`, and `Sales`) and applied least-privilege NTFS permissions through security groups (`GRP-HR`, `GRP-IT`, `GRP-SALES`) rather than assigning permissions to individual user accounts directly (`../screenshots/docs/ntfs-permissions-it-folder.png`).
- Kept inheritance and explicit group assignments clear so authorized department members can read/write their department folder while cross-department access stays restricted.

## Access Testing (Authorized vs. Unauthorized)
- **Authorized Access:** Signed in to `Client-01` with an account in the matching department group (such as `Rohan sharma` / `rohan.sharma` in `GRP-IT`) and verified read/write access to the allowed folder (`../screenshots/docs/corpshare-it-access-verified.png`).
- **Unauthorized Access:** Tested access to a restricted folder without matching group membership on `Client-01` and confirmed access was denied (`../screenshots/docs/corpshare-access-denied.png`, with full troubleshooting details in `../troubleshooting/incident-02-folder-access-denied.md`).