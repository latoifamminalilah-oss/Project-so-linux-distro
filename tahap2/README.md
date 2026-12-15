# RescueOS Minimal ARM64 (Tahap 2 — Buildroot & Custom Kernel Module)

- **Identitas Kelompok:** Kelompok 1 (11 Anggota)
- **Token Wajib Kelompok:** `Kelompok1-IK25A-001`
- **Arsitektur Target:** ARM64 (`aarch64` / Cortex-A53 pada QEMU `virt`)
- **Mekanisme Konfigurasi:** Buildroot `BR2_EXTERNAL` (`RESCUEOS_TAHAP2`)

## Fitur Utama Sistem
1. **Sistem Minimal & Alat Diagnostik:** BusyBox init, `htop`, `strace`, `smartmontools` (`smartctl`), `tcpdump`, serta utilitas *user-space* kustom `topmem-test`.
2. **Modifikasi Kernel B1 (`/proc/topmem_rescue`):** Modul kernel Linux (`topmem_proc.ko`) yang membaca struktur proses kernel secara langsung untuk mengurutkan **Top-N proses dengan konsumsi memori fisik (RSS) terbesar**, lengkap dengan grafik batang beban RAM dan token `Kelompok1-IK25A-001`.
3. **Manajemen Pengguna & Layanan Boot:** Akun `root` dan akun non-root `rescue`, serta skrip init `/etc/init.d/S99rescue-boot` yang memuat modul kernel secara otomatis saat *booting*.

## Cara Kompilasi (Build)
    mkdir -p ~/buildroot-out
    make -C ~/buildroot-src O=~/buildroot-out BR2_EXTERNAL=~/Project-so-linux-distro/tahap2 rescueos_aarch64_defconfig
    make -C ~/buildroot-out -j$(nproc)

## Cara Menjalankan di QEMU & Perintah Demo
    ~/Project-so-linux-distro/tahap2/run.sh

Perintah pengujian di dalam QEMU:
- `cat /proc/topmem_rescue` atau `cekmem` (menampilkan tabel & grafik RAM dari kernel)
- `topmem-test` atau `ujikernel` (memverifikasi validitas output & token kelompok)
- `lsmod`, `rmmod topmem_proc`, `insmod /lib/modules/*/extra/topmem_proc.ko top_n=3` (uji dinamis modul)

## Tampilan Sistem & Hasil Pengujian

### 1. Booting & Banner Cyber-HUD RescueOS
![Banner RescueOS ARM64](docs/images/ss4-banner.jpeg)

### 2. Verifikasi Modul Kernel (`topmem_proc` & `/proc/topmem_rescue`)
![Output /proc/topmem_rescue](docs/images/ss6-topmem.jpeg)

### 3. Utilitas Diagnostik & Program Uji Userspace (`topmem-test`)
![Diagnostik dan topmem-test](docs/images/ss7-tools.jpeg)
