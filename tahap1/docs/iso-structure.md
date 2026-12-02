# Struktur Internal Berkas ISO RescueOS (Cubic - Tahap 1)

Berkas image ISO **RescueOS (Clawix Edition)** yang dibangun menggunakan Cubic memiliki susunan komponen utama berikut:

- **`/casper/filesystem.squashfs`**: Sistem berkas terkompresi *read-only* berisi root filesystem Ubuntu yang telah dipangkas paket bloatware-nya serta dilengkapi lingkungan desktop XFCE, LightDM, dan skrip utilitas `rescue-*`.
- **`/casper/vmlinuz` & `/casper/initrd`**: Kernel Linux beserta *initial ramdisk* yang telah diperbarui melalui `update-initramfs -u` untuk memuat tema splash screen Plymouth `clawix`.
- **`/casper/filesystem.manifest`**: Daftar lengkap seluruh paket `.deb` yang terpasang di dalam sistem operasi.
- **`/boot/grub/grub.cfg`**: Konfigurasi menu bootloader untuk mode Live standar maupun *Safe Graphics*.
