<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/rescue-hero-banner.svg" width="100%" alt="RescueOS Clawix Edition — Cyber-HUD Banner" />
</p>

<p align="center">
  <a href="./tahap1/">📁 Tahap 1 (ISO Distro)</a> •
  <a href="./tahap2/">⚡ Tahap 2 (Buildroot ARM64)</a> •
  <a href="[https://drive.google.com/drive/folders/1GBOxqodlAw0F769KSsTuAAmFoC00cOkF?usp=sharing](https://drive.google.com/drive/folders/1GBOxqodlAw0F769KSsTuAAmFoC00cOkF?usp=sharing)">⬇️ Unduh ISO</a> •
  <a href="./tahap1/LAPORAN-PROGRESS.md">📋 Log Cubic</a> •
  <a href="./tahap2/README.md">🧩 Dokumentasi Kernel</a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/divider-ecg.svg" width="100%" alt="ECG Divider" />
</p>

### 🛡️ Tentang RescueOS — Clawix Edition

**RescueOS (Clawix Edition)** adalah sistem operasi Linux kustom bertema **diagnostik, pemulihan sistem (*system recovery*), manajemen partisi, forensik digital, serta diagnostik jaringan & perangkat keras** yang dikembangkan melalui dua pendekatan sekaligus:
1. **Tahap 1 (`amd64`):** Remastering **Ubuntu 22.04.5 LTS (Jammy Jellyfish)** dengan **Cubic** (SquashFS `zstd`), desktop ringan **XFCE4**, Plymouth *cyber-pulse*, **22 perkakas *rescue/forensics***, dan Cyber Terminal HUD.
2. **Tahap 2 (`aarch64`):** Sistem Linux minimal berbasis **Buildroot `BR2_EXTERNAL`** (`RESCUEOS_TAHAP2`) untuk **QEMU `virt` Cortex-A53** dengan kernel kustom **`6.1.44-rescueos-arm64`**, **BusyBox Init**, dan modul kernel B1 **`topmem_proc.ko`** (`/proc/topmem_rescue`).

---

### 📂 Progres Pengembangan

| Tahap | Fokus Pengembangan | Status | Dokumentasi & Laporan |
| :---: | :--- | :---: | :--- |
| **Tahap 1** | Base Ubuntu 22.04.5 LTS, pembersihan *bloatware* & telemetri, integrasi **22 paket *rescue/forensics***, Plymouth boot *cyber-pulse*, desktop XFCE4, & Cyber Terminal HUD | ✅ **Selesai** | [Folder `tahap1/`](./tahap1/) • [README](./tahap1/README.md) • [Laporan & Log Cubic](./tahap1/LAPORAN-PROGRESS.md) |
| **Tahap 2** | Buildroot ARM64 (`aarch64`), kernel kustom `6.1.44-rescueos-arm64`, modul **`/proc/topmem_rescue`**, `topmem-test`, layanan `S99rescue-boot`, & audit `verify-rubric.sh` (17/17 OK) | ✅ **Selesai** | [Folder `tahap2/`](./tahap2/) • [Dokumentasi](./tahap2/README.md) |
| **Tahap 3** | Pengumpulan metrik terukur, diagram alur boot, analisis *trade-off* konsep OS, laporan PDF, & demo akhir | 🚧 **Dalam Proses** | *Segera diunggah* |

<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/divider-ecg.svg" width="100%" alt="ECG Divider" />
</p>

### 🧬 Arsitektur & Alur Boot Dual-System

<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/architecture-flow.svg" width="100%" alt="Diagram Alur Boot Tahap 1 vs Tahap 2" />
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/terminal-hud-demo.svg" width="100%" alt="Simulasi Animasi Terminal RescueOS /proc/topmem_rescue" />
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/divider-ecg.svg" width="100%" alt="ECG Divider" />
</p>

### 📸 Galeri Bukti Pengujian (Klik untuk Membuka)

<details>
<summary><b>🖥️ Lihat Screenshot Tahap 1 — Desktop XFCE4, Plymouth & Terminal HUD</b></summary>
<br />
<table>
  <tr>
    <td align="center"><img src="./tahap1/docs/01-boot-plymouth.png" width="420" /><br /><sub><b>Boot Splash Plymouth (Clawix Cyber-Pulse)</b></sub></td>
    <td align="center"><img src="./tahap1/docs/02-desktop-live.png" width="420" /><br /><sub><b>Desktop Live XFCE4 (Clawix Edition)</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="./tahap1/docs/03-terminal-hud.png" width="420" /><br /><sub><b>Cyber Terminal HUD & Menu Interaktif <code>tools</code></b></sub></td>
    <td align="center"><img src="./tahap1/docs/06-os-release-ram.png" width="420" /><br /><sub><b>Verifikasi OS Release & Efisiensi RAM Idle</b></sub></td>
  </tr>
</table>
</details>

<details>
<summary><b>⚡ Lihat Screenshot Tahap 2 — Buildroot ARM64 & Modul Kernel <code>/proc/topmem_rescue</code></b></summary>
<br />
<table>
  <tr>
    <td align="center"><img src="./tahap2/docs/images/ss4-banner.jpeg" width="320" /><br /><sub><b>Booting & Banner Cyber-HUD ARM64</b></sub></td>
    <td align="center"><img src="./tahap2/docs/images/ss6-topmem.jpeg" width="320" /><br /><sub><b>Output Modul <code>/proc/topmem_rescue</code></b></sub></td>
    <td align="center"><img src="./tahap2/docs/images/ss7-tools.jpeg" width="320" /><br /><sub><b>Diagnostik & Uji Userspace <code>topmem-test</code></b></sub></td>
  </tr>
</table>
</details>

<br />

### 🚀 Quick Start & Audit Repositori (Tahap 2)

```bash
# 1. Validasi seluruh 17 berkas wajib Tahap 2
./tahap2/verify-rubric.sh

# 2. Jalankan RescueOS Minimal ARM64 di QEMU
./tahap2/run.sh

# 3. Di dalam konsol QEMU:
cekmem       # alias: cat /proc/topmem_rescue
ujikernel    # alias: topmem-test
```

<p align="center">
<img src="https://raw.githubusercontent.com/latoifamminalilah-oss/Project-so-linux-distro/main/.github/assets/footer-hud.svg" width="100%" alt="RescueOS Footer HUD" />
</p>
