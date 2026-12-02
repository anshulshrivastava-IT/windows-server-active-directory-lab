# 01 — Architecture and Environment

## Project Objective
This homelab simulates a small corporate Windows Active Directory environment (`corp.local`) using Oracle VirtualBox to practice core IT infrastructure administration, group-based file share security, Group Policy deployment, and incident troubleshooting.

## Host Machine Specifications
- **Device Name:** `AnshuIPC`
- **Hardware Model:** HP Pavilion Laptop 15 (`eg2xxx`)
- **Processor:** 12th Gen Intel(R) Core(TM) i5-1240P (1.70 GHz)
- **Memory (RAM):** 16.0 GB (15.7 GB usable, 3200 MT/s)
- **Graphics:** Intel(R) Iris(R) Xe Graphics
- **Storage:** ~477 GB usable capacity (274 GB used at time of capture)
- **Operating System:** 64-bit Windows, x64-based processor

## Virtual Machine Specifications

| VM Name | Role | Guest OS | RAM | vCPUs | Virtual Disk | Network Adapters |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `DC01-WinServer2022` | Domain Controller / File & DNS Server (`corp.local`) | Windows Server 2022 (64-bit) | 4096 MB (4 GB) | 2 | 50.00 GB (`DC01-WinServer2022.vdi`) | Adapter 1: NAT<br>Adapter 2: Internal Network (`CorpLabNet`) |
| `Client-01` | Domain-Joined Workstation | Windows 11 (64-bit) | 4096 MB (4 GB) | 4 | 80.00 GB (`Client-01.vdi`) | Adapter 1: Internal Network (`CorpLabNet`) |

## Network Topology & VirtualBox Configuration
- **Isolated Lab Segment:** Both `DC01-WinServer2022` and `Client-01` connect on the `CorpLabNet` VirtualBox Internal Network so domain traffic, DNS, SMB file sharing (`CorpShare`), and Group Policy stay isolated from external networks.
- **Internet / Host Access:** `DC01-WinServer2022` also has a `NAT` adapter configured on Adapter 1.
- **Addressing & DNS:**
  - Domain: `corp.local`
  - `DC01` IP: `192.168.10.10` (verify against your `ipconfig /all` output before committing)
  - `Client-01` IP & DNS: Configured to resolve `corp.local` via `DC01`

```text
Host: AnshuIPC (HP Pavilion 15, i5-1240P, 16 GB RAM)
└── VirtualBox
    ├── DC01-WinServer2022 (4 GB RAM, 2 vCPU, 50 GB)
    │   ├── Adapter 1: NAT
    │   └── Adapter 2: CorpLabNet (corp.local)
    └── Client-01 (4 GB RAM, 4 vCPU, 80 GB)
        └── Adapter 1: CorpLabNet
```




## Naming & Environment Notes
- The VirtualBox VM is named `DC01-WinServer2022` and is referenced as `DC-01` or `DC01` in network paths, file share paths, and Group Policy settings.
- Test accounts used during lab validation include `Rohan sharma` (`rohan.sharma`).

## Windows Server Installation & Initial Configuration
- Installed Windows Server 2022 (64-bit) on `DC01-WinServer2022` and Windows 11 (64-bit) on `Client-01`.
- Configured VirtualBox Guest Additions and internal networking (`CorpLabNet`) so the VMs communicate on an isolated lab network.
- Prepared server network settings and roles prior to promoting the server to a Domain Controller (`corp.local`).