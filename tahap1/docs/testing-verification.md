# Skenario Pengujian & Checklist Verifikasi ISO RescueOS (Tahap 1)

Pengujian dilakukan pada lingkungan virtual **Oracle VM VirtualBox** (2 vCPU, 2048 MB RAM, 20 GB VDI) untuk memastikan seluruh komponen kustomisasi berjalan tanpa galat.

## Matriks Verifikasi Fungsional
1. **Boot Splash Screen (`01-boot-plymouth.png`)**
   - *Skenario:* Menjalankan boot dari berkas ISO hasil generate Cubic.
   - *Hasil:* Animasi logo Plymouth `clawix` tampil mulus tanpa teks error kernel.
2. **Lingkungan Desktop Live (`02-desktop-live.png`)**
   - *Skenario:* Masuk ke sesi Live Desktop secara otomatis.
   - *Hasil:* Wallpaper kustom **RescueOS (Clawix Edition)** dan tata letak desktop termuat sempurna.
3. **Terminal HUD & Banner Identitas (`03-terminal-hud.png`)**
   - *Skenario:* Membuka emulator terminal dengan profil `terminalrc` dan `bash.bashrc.snippet`.
   - *Hasil:* Skrip `rescueos-banner` menampilkan ASCII banner, info sistem.
4. **Proses Instalasi Sistem (`04-installer-process.png`)**
   - *Skenario:* Menjalankan installer sistem operasi ke partisi disk virtual.
   - *Hasil:* Partisi dan penyalinan sistem berkas berjalan lancar hingga selesai.
5. **Desktop Terinstal & Verifikasi Memori (`05-desktop-installed.png` & `06-os-release-ram.png`)**
   - *Skenario:* Reboot tanpa media ISO dan memeriksa `/etc/os-release` serta `free -h`.
   - *Hasil:* Sistem booting mandiri dengan identitas **RescueOS** dan penggunaan RAM yang efisien.
