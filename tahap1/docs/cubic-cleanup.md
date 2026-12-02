# Daftar Pemangkasan Paket Ubuntu (Cubic - Tahap 1)

Untuk menekan ukuran ISO **RescueOS (Clawix Edition)** dan mempercepat waktu *booting* Live CD, paket-paket desktop non-esensial berikut telah dihapus di dalam lingkungan chroot Cubic:

- **Office & Email:** `libreoffice-*`, `thunderbird`
- **Multimedia & Games:** `rhythmbox`, `totem`, `shotwell`, `cheese`, `aisleriot`, `gnome-mahjongg`, `gnome-mines`, `gnome-sudoku`
- **Lainnya:** `transmission-*`, `remmina`, `yelp`
- **Pembersihan Cache:** Eksekusi `apt autoremove --purge` dan `apt clean` sebelum pembungkusan ulang SquashFS/ISO.
