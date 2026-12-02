# Kebijakan Keamanan Akun & Sesi Live (RescueOS - Tahap 1)

Untuk menjaga keseimbangan antara kemudahan operasional saat keadaan darurat (*system recovery*) dan keamanan akses pada sesi Live ISO **RescueOS (Clawix Edition)**, diterapkan pengaturan berikut:

1. **Privileges Terbatas & Terarah (`sudoers-rescueos`):**
   - Pengguna sesi Live (`rescue`) diberikan akses eksekusi langsung ke seluruh skrip utilitas `rescue-*` untuk mempercepat penanganan masalah partisi, jaringan, maupun bootloader.
2. **Pencegahan Layanan Terbuka Tanpa Izin:**
   - Tidak mengaktifkan server SSH secara bawaan pada sesi Live ISO agar mesin target yang sedang diperbaiki tidak dapat diakses dari luar melalui jaringan lokal.
3. **Isolasi Penyimpanan Target:**
   - Seluruh operasi baca/tulis ke disk internal pengguna dilakukan secara eksplisit oleh operator melalui terminal atau GParted.
