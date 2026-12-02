# Arsitektur Antarmuka Grafis & Booting RescueOS (Tahap 1)

Untuk menjaga performa tetap ringan di lingkungan Live ISO maupun instalasi lokal, RescueOS menerapkan alur grafis minimalis berikut:

1. **GRUB Bootloader:** Menyediakan opsi *Live Mode* standar dan *Safe Graphics* (`nomodeset`).
2. **Plymouth (`clawix`):** Menampilkan animasi splash screen kustom yang tertanam di dalam `initramfs` untuk menyembunyikan log kernel mentah.
3. **LightDM (`lightdm-gtk-greeter`):** Mengelola sesi X11 dengan jejak memori minimal dan mendukung *autologin* ke sesi Live.
4. **XFCE Desktop Environment:** Lingkungan desktop utama berbeban ringan (~550 MB RAM idle) yang dilengkapi panel minimalis, wallpaper kustom, serta Terminal HUD (`rescueos-banner`).
