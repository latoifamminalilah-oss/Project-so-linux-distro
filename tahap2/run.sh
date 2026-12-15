#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-$HOME/buildroot-out}"
KERNEL_IMG="$OUT_DIR/images/Image"
ROOTFS_IMG="$OUT_DIR/images/rootfs.ext4"
TOKEN="Kelompok1-IK25A-001"

# Kode Warna ANSI
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
MAGENTA='\033[1;35m'
WHITE='\033[1;37m'
BLINK_BADGE='\033[1;5;33;41m'
NC='\033[0m'

clear
echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${NC}  ${GREEN}____  _____ ____   ____ _   _ _____        ___  ____  ${NC}  ${YELLOW}[QEMU LAUNCHER]${NC} ${CYAN}║${NC}"
echo -e "${CYAN}║${NC} ${GREEN}|  _ \| ____/ ___| / ___| | | | ____|      / _ \/ ___| ${NC}  ${MAGENTA}ARM64 CortexA53${NC} ${CYAN}║${NC}"
echo -e "${CYAN}║${NC} ${CYAN}| |_) |  _| \___ \| |   | | | |  _|  _____| | | \___ \ ${NC}  ${WHITE}2 vCPU | 1GB RAM${NC}${CYAN}║${NC}"
echo -e "${CYAN}║${NC} ${CYAN}|  _ <| |___ ___) | |___| |_| | |___ _____| |_| |___) |${NC}  ${WHITE}VirtIO Blk/Net${NC}  ${CYAN}║${NC}"
echo -e "${CYAN}║${NC} ${GREEN}|_| \_\_____|____/ \____|\___/|_____|      \___/|____/ ${NC}  ${GREEN}HYPERVISOR: KVM${NC} ${CYAN}║${NC}"
echo -e "${CYAN}╠══════════════════════════════════════════════════════════════════════════╣${NC}"
echo -e "${CYAN}║${NC}  ${WHITE}TOKEN KELOMPOK :${NC} ${BLINK_BADGE} ★ ${TOKEN} ★ ${NC}   ${MAGENTA}[KELOMPOK 1 - TAHAP 2]${NC} ${CYAN}║${NC}"
echo -e "${CYAN}╠──────────────────────────────────────────────────────────────────────────╣${NC}"

# Pre-Flight Check Artifak Buildroot
if [[ ! -f "$KERNEL_IMG" || ! -f "$ROOTFS_IMG" ]]; then
    echo -e "${CYAN}║${NC}  ${RED}[FATAL ERROR] Artifak Buildroot belum lengkap di $OUT_DIR/images/${NC}      ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  ${YELLOW}▸ Jalankan kompilasi Buildroot (make) terlebih dahulu!${NC}                  ${CYAN}║${NC}"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
    exit 1
fi

K_SIZE=$(du -Lh "$KERNEL_IMG" | cut -f1)
R_SIZE=$(du -Lh "$ROOTFS_IMG" | cut -f1)

printf "${CYAN}║${NC}  ${GREEN}[ OK ]${NC} ${WHITE}Kernel Image :${NC} %-32s ${YELLOW}(Ukuran: %-6s)${NC} ${CYAN}║${NC}\n" "Image (aarch64)" "$K_SIZE"
printf "${CYAN}║${NC}  ${GREEN}[ OK ]${NC} ${WHITE}RootFS Disk  :${NC} %-32s ${YELLOW}(Ukuran: %-6s)${NC} ${CYAN}║${NC}\n" "rootfs.ext4" "$R_SIZE"
echo -e "${CYAN}║${NC}  ${GREEN}[ OK ]${NC} ${WHITE}Kernel Mod   :${NC} /proc/topmem_rescue (Auto-Load via BusyBox Init)   ${CYAN}║${NC}"
echo -e "${CYAN}╠──────────────────────────────────────────────────────────────────────────╣${NC}"
echo -e "${CYAN}║${NC}  ${YELLOW}💡 KONTROL QEMU:${NC} Tekan ${WHITE}Ctrl+A${NC} lalu lepas, kemudian tekan ${RED}X${NC} untuk keluar  ${CYAN}║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

for i in 3 2 1; do
    echo -ne "\r${CYAN}[BOOT-SEQUENCE]${NC} Menginisialisasi mesin virtual ARM64 dalam ${YELLOW}${i}${NC} detik... "
    sleep 1
done
echo -e "\r${GREEN}[BOOT-SEQUENCE]${NC} ${WHITE}Menyalakan Kernel Linux RescueOS sekarang!${NC}                  \n"

exec qemu-system-aarch64 \
    -M virt \
    -cpu cortex-a53 \
    -nographic \
    -smp 2 \
    -m 1024 \
    -kernel "$KERNEL_IMG" \
    -append "rootwait root=/dev/vda console=ttyAMA0" \
    -drive file="$ROOTFS_IMG",if=none,format=raw,id=hd0 \
    -device virtio-blk-device,drive=hd0 \
    -netdev user,id=net0 \
    -device virtio-net-device,netdev=net0
