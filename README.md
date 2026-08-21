# YouTube Minimalist AdBlock Builder (GitHub Actions)

Otomatisasi build APK resmi YouTube yang **hanya mengambil patch AdBlock (penghilang iklan)** dan **dukungan Login Akun Google**.

---

## ✨ Fitur Utama
* 📺 **Tampilan 100% Asli YouTube**: Menggunakan basis APK resmi YouTube, sehingga antarmuka, navigasi, dan fitur dasar tetap sama persis seperti aslinya.
* 🚫 **Bebas Iklan Video (`video-ads`)**: Tidak ada iklan sebelum video, di tengah video (mid-roll), maupun di akhir video.
* 🚫 **Bebas Iklan Feed (`general-ads`)**: Menghilangkan iklan banner di halaman beranda, hasil pencarian, dan rekomendasi.
* 🔑 **Bisa Login Akun Google (`gms-core-support`)**: Mendukung login akun YouTube/Google Anda dengan aman menggunakan *GmsCore / microG*.
* ⚡ **Minimalis & Ringan**: Tidak menambahkan fitur-fitur kompleks yang memberatkan aplikasi, murni hanya menghilangkan iklan.

---

## 🚀 Cara Menggunakan (Build via GitHub Actions)

### Langkah 1: Buat / Upload ke Repository GitHub Anda
1. Buat repository baru di GitHub (disarankan diset ke **Private**).
2. Upload seluruh isi folder ini ke repository GitHub Anda:
   ```bash
   git init
   git add .
   git commit -m "feat: initial youtube adblock builder setup"
   git branch -M main
   git remote add origin https://github.com/USERNAME-ANDA/NAMA-REPO-ANDA.git
   git push -u origin main
   ```

### Langkah 2: Jalankan Build Otomatis
1. Buka repository Anda di browser.
2. Klik tab **Actions** di bagian atas.
3. Di sisi kiri, pilih workflow **`Build YouTube Adblock-Only APK`**.
4. Klik tombol **Run workflow** $\rightarrow$ lalu klik tombol hijau **Run workflow**.
5. Tunggu proses build selesai (sekitar 2–3 menit).

### Langkah 3: Unduh File APK
Setelah workflow selesai (centang hijau):
* **Cara A (Tab Actions):** Klik nama job yang baru saja selesai, lalu *scroll* ke bagian bawah pada tabel **Artifacts**. Anda akan menemukan file **`YouTube-Adblock-APK.zip`** (berisi file APK YouTube dan GmsCore).
* **Cara B (Tab Releases):** Di halaman utama repo, klik **Releases** di sisi kanan untuk mengunduh langsung file `.apk`.

---

## 📱 Cara Install di HP Android

Agar bisa login ke akun Google tanpa kendala:
1. **Langkah 1**: Install terlebih dahulu file **`GmsCore-microG.apk`** di HP Anda.
2. **Langkah 2**: Install file **`YouTube-Adblock-Only.apk`**.
3. **Langkah 3**: Buka aplikasi YouTube, klik ikon profil di pojok kanan atas, lalu login ke akun Google Anda seperti biasa.

---

## ⚙️ Kustomisasi Patch
File konfigurasi patch utama terletak di [`patches.txt`](file:///home/ubuntu/youtube-adblock-builder/patches.txt):
* `video-ads` : Blokir iklan video
* `general-ads` : Blokir iklan beranda/feed
* `gms-core-support` : Integrasi login Google microG
