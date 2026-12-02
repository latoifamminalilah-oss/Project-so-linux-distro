#!/bin/bash
# Skrip Verifikasi Integritas Berkas ISO RescueOS (Clawix Edition) - Tahap 1

ISO_TARGET="${1:-RescueOS-Clawix-1.0-amd64.iso}"

if [ ! -f "$ISO_TARGET" ]; then
    echo "[INFO] Berkas $ISO_TARGET tidak ditemukan di direktori saat ini."
    echo "Penggunaan: ./verify-iso.sh <nama-file.iso>"
    exit 1
fi

echo "=== VERIFIKASI INTEGRITAS ISO RESCUE-OS ==="
echo "Nama Berkas : $ISO_TARGET"
echo "Ukuran File : $(du -h "$ISO_TARGET" | cut -f1)"
echo "SHA256 Hash : $(sha256sum "$ISO_TARGET" | awk '{print $1}')"
echo "=========================================="
