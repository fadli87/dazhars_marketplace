# 📦 D'Azhars Marketplace - B2B & B2C Web Portal

[![Flutter Version](https://img.shields.io/badge/Flutter-3.44.6-blue.svg?logo=flutter)](https://flutter.dev)
[![State Management](https://img.shields.io/badge/State--Management-Riverpod%20v2-purple.svg?logo=riverpod)](https://riverpod.dev)
[![Backend Service](https://img.shields.io/badge/Backend-Supabase-green.svg?logo=supabase)](https://supabase.com)
[![Routing](https://img.shields.io/badge/Routing-GoRouter-orange.svg)](https://pub.dev/packages/go_router)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**D'Azhars Marketplace** adalah aplikasi web modern berbasis Flutter yang dirancang khusus sebagai portal pemesanan dan katalog interaktif untuk transaksi bisnis-ke-bisnis (B2B) dan bisnis-ke-konsumen (B2C). Proyek ini merupakan bagian dari ekosistem **D'Azhars Systems** yang di-refactor secara arsitektural untuk performa maksimal di platform Web, menggunakan arsitektur modern berbasis kontainer state dan meminimalkan query SQL langsung dari client.

---

## ✨ Fitur Utama

- 🔐 **B2B Agent Portal**: Halaman login aman terintegrasi dengan otentikasi Supabase Auth bagi agen dan toko rekanan.
- 📦 **Katalog Produk Dinamis**: Pencarian dan filter produk yang cepat, responsif, dan dirancang dengan estetika modern.
- 🛒 **Sistem Keranjang Terintegrasi**: Manajemen kuantitas produk secara langsung sebelum melakukan checkout pesanan.
- 🎨 **UI Modern & Konsisten**: Tema ungu-biru khas D'Azhars dengan responsivitas tinggi di berbagai ukuran layar (Desktop & Mobile Web).
- 🔗 **Web Routing Presisi**: Navigasi menggunakan URL yang ramah SEO dan mudah dibagikan berkat implementasi `go_router`.

---

## 🛠️ Tech Stack & Arsitektur

Aplikasi ini dibangun menggunakan teknologi mutakhir dalam ekosistem Flutter:

- **Frontend Framework**: [Flutter Web](https://flutter.dev/web) (Channel Stable, Flutter `3.44.6`).
- **State Management**: [Riverpod v2](https://riverpod.dev/) — Memisahkan logika bisnis dari UI, mempermudah pengujian, dan menjamin state yang sinkron.
- **Backend-as-a-Service (BaaS)**: [Supabase Flutter SDK](https://supabase.com) — Mengatur Autentikasi Agen, Realtime Database, dan Media Storage.
- **Routing**: [GoRouter](https://pub.dev/packages/go_router) — Pengendalian alur navigasi berbasis deklaratif yang cocok untuk ekosistem Web.
- **Environment Management**: [Flutter Dotenv](https://pub.dev/packages/flutter_dotenv) — Mengisolasi rahasia API Key dan URL Supabase dengan aman.

---

## 📂 Struktur Direktori Proyek

Arsitektur aplikasi menggunakan pendekatan **Feature-First Architecture** untuk kemudahan pemeliharaan dan skalabilitas ke depannya:

```text
lib/
├── core/
│   ├── app_theme.dart     # Konfigurasi warna, tipografi, dan gaya tombol global
│   └── router.dart        # Konfigurasi deklaratif rute halaman (GoRouter)
├── features/
│   ├── account/           # Fitur manajemen profil pengguna
│   ├── auth/              # Layanan masuk (login) portal agen
│   ├── cart/              # Logika dan UI keranjang belanja
│   ├── catalog/           # Halaman utama katalog & pencarian produk
│   └── orders/            # Manajemen riwayat pemesanan agen
├── providers/
│   └── supabase_provider.dart # Penyedia client Supabase global via Riverpod
└── main.dart              # Titik masuk utama aplikasi (Inisialisasi dotenv & Supabase)
```

---

## 🚀 Memulai (Panduan Instalasi)

### 1. Prasyarat
Pastikan Flutter SDK sudah terinstal di komputer Anda:
```bash
flutter --version
# Disarankan menggunakan Flutter >= 3.44.0
```

### 2. Kloning Repositori
```bash
git clone https://github.com/fadli87/dazhars_marketplace.git
cd dazhars_marketplace
```

### 3. Konfigurasi Environment (`.env`)
Buat sebuah file bernama `.env` di direktori utama proyek, kemudian masukkan kredensial Supabase Anda:
```env
SUPABASE_URL=https://your-supabase-project.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### 4. Unduh Dependencies
```bash
flutter pub get
```

### 5. Jalankan Aplikasi di Browser (Chrome)
```bash
flutter run -d chrome
```

---

## 📈 Rencana Pengembangan Selanjutnya (Roadmap)

- [ ] Integrasi penuh tabel `products` asli dari Supabase untuk menggantikan Mock Data.
- [ ] Implementasi Riverpod State untuk fungsionalitas keranjang belanja lintas halaman.
- [ ] Implementasi fungsi checkout otomatis yang terhubung ke sistem inventarisasi utama.
- [ ] Halaman status pesanan & pelacakan pengiriman bagi agen.
- [ ] Pengurangan kode SQL langsung di backend sejalan dengan migrasi database di ekosistem D'Azhars Systems.

---

## ⚖️ Lisensi

Proyek ini dilisensikan di bawah **MIT License**. Lihat file [LICENSE](LICENSE) untuk informasi lebih lanjut.

Ditulis dengan 💻 oleh **[Fadli Santoso](https://github.com/fadli87)** sebagai solo developer.
