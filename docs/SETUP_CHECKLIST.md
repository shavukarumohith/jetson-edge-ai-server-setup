# Quick Setup & Verification Checklist

Use this printable checklist to repeat the reComputer J4012 (Jetson Orin NX 16GB) setup cleanly without missing a step.

## Before You Start
- [ ] Physical Mini PC available with **Ubuntu 22.04 LTS (`x86_64`)** (avoid VMs)
- [ ] Free disk space on host PC: at least **42 GB**
- [ ] Free space on target NVMe SSD: at least **40 GB** (256 GB recommended by SDK Manager)
- [ ] Data-capable **USB-C cable** (not charge-only)
- [ ] **Ethernet cable** connecting host and Jetson to the same local network
- [ ] **HDMI cable** + monitor (for checking IP/first boot if needed)
- [ ] **1 jumper wire** (for `FC REC` + `GND`)
- [ ] Free **NVIDIA Developer account**

## Phase 1 — Host Preparation
- [ ] Flash Ubuntu 22.04 ISO onto USB drive using Rufus (**GPT**)
- [ ] Boot host PC from USB (adjust BIOS boot order) and complete Ubuntu installation
- [ ] Download and install NVIDIA SDK Manager:
  ```bash
  sudo apt install ./sdkmanager_*_amd64.deb
  ```

## Phase 2 — Force Recovery & Flash
- [ ] Power off the Jetson completely
- [ ] Connect jumper wire between **`FC REC`** and **`GND`** on the `J401` header
- [ ] Connect USB-C data cable between Jetson and host PC
- [ ] Power on the Jetson
- [ ] Confirm detection on host PC (`0955:7323` = Jetson Orin NX 16GB):
  ```bash
  lsusb | grep -i nvidia
  ```
- [ ] In SDK Manager Step 01: select **Jetson Orin NX 16GB** + **JetPack 6.2.2**
- [ ] In SDK Manager Step 02: confirm OS image & desired runtime components + accept license
- [ ] In SDK Manager Step 03 (Flash dialog): select **Pre-Config**, set **Storage Device: NVMe**
- [ ] Ensure host firewall allows NFS if flashing fails
- [ ] Wait for `Flash Jetson Linux -> Success`
- [ ] **Remove the `FC REC`–`GND` jumper wire** before rebooting

## Phase 3 — SDK Runtime Installation
- [ ] Boot Jetson from NVMe and confirm network connection via Ethernet
- [ ] Find Jetson IP address using `hostname -I`
- [ ] In SDK Manager SDK install dialog: select **Ethernet**, enter IPv4 + credentials, click **Install**
- [ ] Confirm final green banner: **`INSTALLATION COMPLETED SUCCESSFULLY`**

## Phase 4 — Verify & Document
- [ ] Run `./scripts/verify_jetson.sh` on the Jetson
- [ ] Confirm root filesystem (`/`) is mounted on `nvme0n1p*`
- [ ] Confirm JetPack package is installed
- [ ] Check live GPU/thermal stats with `sudo tegrastats`
- [ ] Confirm **`MAXN SUPER`** mode is **NOT** enabled on the `J401` carrier board
- [ ] Redact any usernames, passwords, local paths, and IP addresses before sharing screenshots publicly
