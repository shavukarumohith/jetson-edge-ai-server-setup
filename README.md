# Edge AI Server Setup — NVIDIA Jetson Orin NX (reComputer J4012)

![Edge AI Server Setup Banner](assets/github-banner.png)

![Hardware](https://img.shields.io/badge/Hardware-reComputer%20J4012-76B900?style=flat-square&logo=nvidia&logoColor=white)
![Module](https://img.shields.io/badge/Module-Jetson%20Orin%20NX%2016GB-76B900?style=flat-square&logo=nvidia&logoColor=white)
![JetPack](https://img.shields.io/badge/JetPack-6.2.2-1F2937?style=flat-square)
![Host OS](https://img.shields.io/badge/Host-Ubuntu%2022.04%20x86__64-E95420?style=flat-square&logo=ubuntu&logoColor=white)
![Status](https://img.shields.io/badge/Status-Verified%20%26%20Ready-16A34A?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-3B82F6?style=flat-square)

---

## In Plain English — What Is This Project?

Think of this as **setting up a dedicated mini-server designed specifically for AI cameras and computer vision** — right at the factory or site, instead of sending video to the cloud.

Starting from bare hardware, I prepared a Linux workstation, flashed the operating system directly onto fast NVMe SSD storage, installed NVIDIA's full AI runtime stack (CUDA, Computer Vision, Container Runtime, and Multimedia), and verified the device is ready for real-time edge AI workloads.

> **Why it matters:** Reliable AI deployments start with clean, repeatable infrastructure. Before any model can run in production, the hardware, OS, drivers, storage, and networking have to be provisioned correctly.

---

## Skills Demonstrated

This repository documents the practical, hands-on skills practiced during this setup:

| Category | Skills Practiced |
|---|---|
| **Linux & Host Provisioning** | Creating a bootable UEFI/GPT USB, configuring AMI BIOS boot order, installing Ubuntu 22.04 (`x86_64`), managing `.deb` packages via `apt` |
| **Hardware & Embedded Setup** | Entering Force Recovery Mode via carrier board jumpers (`FC REC` + `GND`), USB device verification (`lsusb`, ID `0955:7323`), safe thermal/power awareness |
| **OS Flashing & Storage** | Cross-architecture provisioning (`x86_64` host → `ARM64` target) using NVIDIA SDK Manager, Pre-Config OEM setup, flashing directly to **NVMe SSD** |
| **Networking & Remote Setup** | Host-to-target communication over Ethernet/SSH, IPv4 discovery (`hostname -I`), firewall/NFS considerations during flashing |
| **AI & Runtime Stack** | Deploying JetPack 6.2.2, CUDA Runtime, CUDA-X AI Runtime, Computer Vision Runtime, NVIDIA Container Runtime, and Multimedia libraries |
| **Verification & Documentation** | Post-install validation (`nv_tegra_release`, `lsblk`, `tegrastats`), troubleshooting workflows, clear redacted documentation for public sharing |

---

## How It Works (Architecture)

```mermaid
flowchart LR
    A["Bootable USB\nUbuntu 22.04 ISO\n(Rufus / GPT)"] --> B["Host Workstation\nMini PC (x86_64)\nUbuntu 22.04\nNVIDIA SDK Manager"]
    B -- "1. USB-C Data Cable\nFlash Jetson Linux OS" --> C["Edge AI Server\nreComputer J4012\nJetson Orin NX 16GB\nNVMe SSD"]
    B -- "2. Ethernet / SSH\nInstall AI SDKs" --> C
```

**Simple breakdown of the 2-phase setup:**
1. **Phase 1 — Operating System Flash (via USB-C):** The Jetson boots into Force Recovery Mode so the Ubuntu host can write the Jetson Linux OS onto the NVMe SSD.
2. **Phase 2 — AI Software Install (via Ethernet):** After the Jetson boots normally, SDK Manager connects over the local network to install GPU, AI, computer vision, and container runtimes.

*(New to terms like "Force Recovery Mode" or "JetPack"? See the plain-English [Glossary](docs/GLOSSARY.md).)*

---

## Hardware & Software Specs

| Component | Specification |
|---|---|
| **Edge Device** | Seeed Studio reComputer J4012 (`J401` carrier board) |
| **Compute Module** | NVIDIA Jetson Orin NX 16GB (8-core Arm CPU, 1024-core Ampere GPU, up to 100 TOPS) |
| **Target Storage** | NVMe SSD (primary boot & OS storage) |
| **Host Machine** | Mini PC running Ubuntu 22.04 LTS (`x86_64`) |
| **Provisioning Tool** | NVIDIA SDK Manager (`.deb`, `amd64`) |
| **Software Stack** | NVIDIA JetPack 6.2.2 |
| **Cables & Tools** | USB-C data cable, Gigabit Ethernet cable, HDMI cable, 1 jumper wire |

---

## Step-by-Step Setup Walkthrough

### Step 1: Prepare the Ubuntu 22.04 Host Machine
NVIDIA SDK Manager requires a **physical Ubuntu `x86_64` host** (not a virtual machine) to reliably handle USB recovery handshakes during flashing.

1. Download the Ubuntu 22.04 LTS ISO and flash it onto a USB drive using **Rufus** with **GPT** partition scheme *(note: this erases the USB drive)*.
2. Configure the mini PC BIOS to boot from the USB drive and install Ubuntu 22.04.

![AMI BIOS Boot Menu](images/01-bios-boot-menu.jpg)

3. Create a free [NVIDIA Developer](https://developer.nvidia.com/) account.
4. Download [NVIDIA SDK Manager](https://developer.nvidia.com/sdk-manager) (`.deb`, `amd64`) and install it:

```bash
sudo apt install ./sdkmanager_*_amd64.deb
```

---

### Step 2: Put the Jetson into Force Recovery Mode
Force Recovery Mode temporarily puts the board into a low-level state so the host computer can write a brand-new operating system onto it.

1. Power off the reComputer J4012 completely.
2. Short **`FC REC`** to **`GND`** on the `J401` button header using a jumper wire *(always double-check the silkscreen labels on your carrier board)*.
3. Connect the Jetson to the host PC using a **data-capable USB-C cable**, then power on the Jetson.
4. Confirm the host detects the Jetson Orin NX 16GB (USB ID `0955:7323`):

```bash
lsusb | grep -i nvidia
```

---

### Step 3: Select Target Hardware & Components
Open **NVIDIA SDK Manager** and log in with your NVIDIA Developer account.

- **Product Category:** `Jetson`
- **Host Machine:** `Ubuntu 22.04 - x86_64`
- **Target Hardware:** `Jetson Orin NX 16GB`
- **SDK Version:** `JetPack 6.2.2`

![SDK Manager Target Selection](images/02-sdkmanager-target.jpg)

Review the required disk space (up to 42 GB host / 40 GB target) and confirm both the **Jetson Linux OS image** and **Jetson Runtime Components** are selected:

![SDK Manager Components Selection](images/03-components.jpg)

---

### Step 4: Flash Jetson Linux to NVMe SSD
When prompted before flashing:
- Set **OEM Configuration** to **`Pre-Config`** (allows automated first-boot account creation without needing a keyboard/monitor for the wizard).
- Set **Storage Device** to **`NVMe`**.
- Click **Flash** and wait for OS flashing to finish.
- **Important:** Remove the `FC REC`–`GND` jumper wire before rebooting into the installed OS.

> **Firewall tip:** SDK Manager uses NFS during NVMe flashing. If flashing stalls, verify your host firewall allows NFS or temporarily disable it for the flash step.

![Flashing Jetson Orin NX to NVMe](images/04-flash-to-nvme.jpg)

---

### Step 5: Install AI & Runtime SDK Components (over Ethernet)
After the Jetson boots from NVMe onto the same local network as the host PC:
1. Check the Jetson's IP address on the device with `hostname -I`.
2. In SDK Manager, choose **Ethernet**, enter the Jetson's IPv4 address and credentials, and click **Install**.

![Installing SDK Components over Ethernet](images/05-install-sdk.jpg)

---

### Step 6: Completed Provisioning
Once all target components finish installing, SDK Manager displays the final confirmation:

![Installation Completed Successfully](images/06-success.jpg)

#### Verified Installed Components (from SDK Manager Summary)

| Layer | Component | Size | Status |
|---|---|---|---|
| **Operating System** | Jetson Linux Image | 2,455 MB | OS image ready |
| **OS Flashing** | Flash Jetson Linux (NVMe) | — | Success |
| **System Setup** | Additional Setups | 4.1 MB | Installed |
| **GPU Computing** | CUDA Runtime | 2,199 MB | Installed |
| **AI Acceleration** | CUDA-X AI Runtime | 1,197 MB | Installed |
| **Vision** | Computer Vision Runtime | 45.3 MB | Installed |
| **Containers** | NVIDIA Container Runtime | 4.9 MB | Installed |
| **Video / Media** | Multimedia | 71.9 MB | Installed |

---

### Step 7: Post-Install Verification (on the Jetson)
Run the included read-only check script [`scripts/verify_jetson.sh`](scripts/verify_jetson.sh) or execute the commands manually:

```bash
cat /etc/nv_tegra_release     # Confirm Jetson Linux (L4T) release
lsblk                         # Verify root filesystem is running on NVMe
sudo apt show nvidia-jetpack  # Confirm installed JetPack metapackage
sudo tegrastats               # Live CPU, GPU, memory, and temperature monitor
```

A quick printable version of these steps lives in [`docs/SETUP_CHECKLIST.md`](docs/SETUP_CHECKLIST.md).

---

## Troubleshooting Checklist

Real issues commonly hit during Jetson provisioning — and how to resolve them fast:

| Symptom | What to Check |
|---|---|
| **Board not detected in `lsusb`** | Confirm `FC REC`–`GND` jumper placement, swap to a **data-capable** USB-C cable (many cables are charge-only), then re-check power order |
| **Flash fails or hangs** | Use a physical Ubuntu host (avoid VMs), verify free host disk space (≥ 42 GB), check if a firewall is blocking NFS |
| **SDK install can't connect** | Confirm host and Jetson are on the same network, verify IPv4 address with `hostname -I`, confirm first-boot setup finished |
| **Device boots back into recovery** | Make sure the `FC REC`–`GND` jumper was physically removed after flashing |

---

## Safety & Hardware Notes
- **Thermal safety:** Do **not** enable `MAXN SUPER` power mode on the `J401` carrier board. [Seeed Studio warns](https://wiki.seeedstudio.com/reComputer_J4012_Flash_Jetpack/) that the carrier board cooling solution is not rated for it.
- **Carrier compatibility:** Seeed Studio also publishes `J401`-specific JetPack images — consider using them if carrier-specific peripherals behave unexpectedly.
- **Privacy & security:** Personal credentials, local file paths, and private IP addresses are redacted from all screenshots in this repository.

---

## Roadmap — Next Steps
- [ ] Harden remote access with **SSH key-based authentication** and firewall rules (`ufw`)
- [ ] Deploy a **YOLO object detection model** accelerated with **TensorRT** and benchmark FPS / latency
- [ ] Package the inference workload as a **`systemd` service** (or container) with automatic restart
- [ ] Add lightweight monitoring for GPU utilization, memory, and thermals

---

## Repository Structure

```text
.
├── assets/
│   └── github-banner.png        # Project header & GitHub social preview (1280x640)
├── docs/
│   ├── GLOSSARY.md              # Plain-English guide to every technical term used
│   └── SETUP_CHECKLIST.md       # Quick-reference checklist for repeating the setup
├── images/
│   ├── 01-bios-boot-menu.jpg    # Redacted setup evidence screenshots (Steps 1–6)
│   └── ...
├── scripts/
│   └── verify_jetson.sh         # Read-only verification script for post-install checks
├── LICENSE
└── README.md
```

---

## References
- [Seeed Studio Wiki — Flash JetPack OS on reComputer J4012](https://wiki.seeedstudio.com/reComputer_J4012_Flash_Jetpack/)
- [NVIDIA SDK Manager Documentation](https://developer.nvidia.com/sdk-manager)
- [NVIDIA Jetson Linux & JetPack Archive](https://developer.nvidia.com/embedded/jetpack)

---

*Documented as part of my hands-on learning in Linux server administration, embedded AI hardware, and edge computing infrastructure.*
