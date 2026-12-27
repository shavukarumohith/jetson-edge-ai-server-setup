#!/usr/bin/env bash
# verify_jetson.sh — Read-only post-install verification for Jetson Orin NX
# Usage: chmod +x scripts/verify_jetson.sh && ./scripts/verify_jetson.sh

set -u

echo "=================================================="
echo "  Jetson Edge AI Server — Verification Summary"
echo "=================================================="
echo ""

echo "[1/5] Jetson Linux (L4T) Release:"
if [ -f /etc/nv_tegra_release ]; then
    cat /etc/nv_tegra_release
else
    echo "  /etc/nv_tegra_release not found (are you running this on the Jetson?)"
fi
echo ""

echo "[2/5] Storage Layout (confirm '/' is on NVMe):"
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT
echo ""

echo "[3/5] Disk Usage on Root Filesystem:"
df -h /
echo ""

echo "[4/5] Memory Overview:"
free -h
echo ""

echo "[5/5] Installed NVIDIA JetPack Package:"
if command -v apt >/dev/null 2>&1; then
    apt show nvidia-jetpack 2>/dev/null | grep -E "^(Package|Version|Status):" || echo "  nvidia-jetpack metapackage not reported."
else
    echo "  apt not available."
fi
echo ""

echo "Tip: Run 'sudo tegrastats' to monitor live CPU, GPU, RAM, and temperatures."
echo "=================================================="
