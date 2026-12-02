# 04 — Group Policy Configuration

## Overview
Documents how Group Policy was configured on `DC01-WinServer2022` (`corp.local`) to map the `CorpShare` network folder to drive `Z:` on `Client-01` and how policy application was verified.

## GPO Creation & Linking
- Created a Group Policy Object (`Map-CorpShare-Drive`) in Group Policy Management (`gpmc.msc`) on `DC01-WinServer2022`.
- Configured a Drive Map preference pointing drive letter `Z:` to `\\DC-01\CorpShare` (verify whether `\\DC-01\CorpShare` or `\\DC01\CorpShare` is in your GPO and update if needed).
- Linked the GPO to the target OU(s) (`HR`, `IT`, `Sales`) and adjusted security filtering if required so only intended domain accounts/groups apply it (`../screenshots/docs/gpo-linked-gpmc.png`).

## Policy Refresh & Verification
- Ran `gpupdate /force` on `Client-01` to pull updated Group Policy settings immediately.
- Ran `gpresult /r` to confirm `Map-CorpShare-Drive` applied cleanly without errors (`../screenshots/docs/gpo-applied-gpresult.png`).
- Opened File Explorer on `Client-01` to confirm drive `Z:` appeared and connected to `CorpShare` (`../screenshots/docs/gpo-mapped-drive-verified.png`, with failure cases covered in `../troubleshooting/incident-04-gpo-not-applying.md`).