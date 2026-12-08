#!/usr/bin/env bash
set -e

CYAN='\033[1;36m'
GREEN='\033[1;32m'
RED='\033[1;31m'
NC='\033[0m'

echo -e "${CYAN}=== Audit Kelengkapan Artefak Tahap 2 (Kelompok1-IK25A-001) ===${NC}"
FILES=(
    "external.desc"
    "external.mk"
    "Config.in"
    "configs/rescueos_aarch64_defconfig"
    "configs/linux-minimal.fragment"
    "users_table.txt"
    "overlay/etc/hostname"
    "overlay/etc/issue"
    "overlay/etc/profile"
    "overlay/etc/init.d/S99rescue-boot"
    "package/topmem-mod/src/topmem_proc.c"
    "package/topmem-mod/src/Kbuild"
    "package/topmem-mod/topmem-mod.mk"
    "package/topmem-test/src/topmem_test.c"
    "package/topmem-test/topmem-test.mk"
    "run.sh"
    "README.md"
)

for f in "${FILES[@]}"; do
    TARGET="tahap2/$f"
    if [[ -f "$TARGET" ]]; then
        echo -e "${GREEN}[OK]${NC} $TARGET"
    else
        echo -e "${RED}[MISSING]${NC} $TARGET"
        exit 1
    fi
done
echo -e "${GREEN}Semua 17 berkas wajib lengkap dan siap dikompilasi!${NC}"
