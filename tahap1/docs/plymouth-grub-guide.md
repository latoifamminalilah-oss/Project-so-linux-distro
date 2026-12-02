# Konfigurasi Bootloader GRUB & Plymouth Splash Screen

## 1. Integrasi Tema Plymouth (clawix)
Tema boot screen kustom ditempatkan pada direktori /usr/share/plymouth/themes/clawix/ di dalam chroot Cubic dan diaktifkan menggunakan update-alternatives:
- Mendaftarkan berkas konfigurasi clawix.plymouth dengan prioritas 150.
- Memperbarui image initramfs menggunakan perintah update-initramfs -u agar logo RescueOS tampil sejak tahap awal booting kernel.

## 2. Penyesuaian Menu GRUB Live ISO
- Mengubah label entri utama menjadi *RescueOS 1.0 (Clawix Edition) - Live Mode*.
- Menambahkan opsi *Safe Graphics / Recovery Mode* (nomodeset) untuk kompatibilitas kartu grafis pada perangkat keras lama maupun mesin virtual VirtualBox/QEMU.
