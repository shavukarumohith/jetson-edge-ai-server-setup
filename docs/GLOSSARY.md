# Plain-English Glossary

New to Edge AI or NVIDIA Jetson? Here is every technical term in this repository explained simply.

| Term | Simple Explanation |
|---|---|
| **Edge AI** | Running AI models right on a small computer next to the camera or sensor — instead of sending video over the internet to a cloud server. Faster response, lower bandwidth, better privacy. |
| **Compute Module (Orin NX 16GB)** | The small brain board that contains the CPU, GPU, and memory (RAM). |
| **Carrier Board (J401)** | The larger circuit board the module plugs into. It provides the everyday ports — USB, Ethernet, HDMI, camera connectors, and power. |
| **Host Machine (`x86_64`)** | A regular PC/mini-PC running Ubuntu Linux used to prepare and load the operating system onto the Jetson. |
| **ARM64 Architecture** | The power-efficient chip type used inside the Jetson (similar to phones and Apple Silicon), different from standard Intel/AMD (`x86_64`) PCs. |
| **Jetson Linux (L4T)** | NVIDIA's customized version of Ubuntu Linux built specifically for Jetson hardware. *(L4T = Linux for Tegra.)* |
| **JetPack** | The complete software bundle: Jetson Linux OS + GPU drivers + AI, computer vision, and container libraries. |
| **Flashing** | Writing a fresh bootloader and operating system straight onto the device's storage drive (similar to installing Windows/Linux on a brand-new PC, done over USB for embedded boards). |
| **Force Recovery Mode** | A special startup state (triggered by connecting two pins with a jumper wire) that lets the host PC detect and flash the Jetson over USB. |
| **NVMe SSD** | High-speed solid-state storage directly connected via PCIe — much faster and more reliable than an SD card for real workloads. |
| **Pre-Config (OEM)** | An SDK Manager option that pre-creates the username and password during flashing so the device is ready on first boot. |
| **CUDA / CUDA-X AI** | NVIDIA's software layers that let programs use the GPU's parallel cores for fast AI and math calculations. |
| **Computer Vision Runtime** | Ready-to-use libraries optimized for processing images and video frames on the Jetson. |
| **NVIDIA Container Runtime** | Lets Docker containers directly access the Jetson's GPU so AI apps stay cleanly packaged and portable. |
| **TensorRT** | NVIDIA's inference optimizer that speeds up trained AI models (such as object detectors) for real-time performance. |
| **`tegrastats`** | A built-in Jetson command-line tool that shows live CPU, GPU, RAM usage, and device temperatures. |
