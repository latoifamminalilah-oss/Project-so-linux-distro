# 🛡️ RescueOS — Clawix Edition (v22.04.5 LTS)

**RescueOS (Clawix Edition)** adalah distribusi Linux kustom berbasis **Ubuntu 22.04.5 LTS (Jammy Jellyfish)** dengan lingkungan desktop ringan **XFCE4** yang dirancang khusus untuk keperluan *system recovery*, manajemen partisi, pemulihan data, forensik digital, serta diagnostik jaringan dan perangkat keras.

## 📂 Progres Pengembangan

| Tahap | Fokus Pengembangan | Status | Dokumentasi & Laporan |
| :---: | :--- | :---: | :--- |
| **Tahap 1** | Base Ubuntu 22.04.5 LTS, pembersihan *bloatware* & telemetri, integrasi 22 paket *rescue/forensics*, Plymouth boot *cyber-pulse*, desktop XFCE4, dan Cyber Terminal HUD | ✅ Selesai | [Folder `tahap1/`](./tahap1) • [Laporan Progress & Log Cubic](./tahap1/LAPORAN-PROGRESS.md) |
| **Tahap 2** | Buildroot ARM64 (`aarch64`), kernel kustom `6.1.44-rescueos-arm64`, modul `/proc/topmem_rescue`, `topmem-test`, & Cyber-HUD | ✅ Selesai | [Folder `tahap2/`](./tahap2/) • [Dokumentasi](./tahap2/README.md) |
