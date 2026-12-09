# Ujian Praktikum Pemrograman Mobile (Flutter)

## Identitas Mahasiswa
- **Nama Lengkap**: Noval Rasyah Kurnia Putra
- **NIM**: 20250801060
- **Kategori NIM**: NIM Genap (Digit Terakhir: `0`)
- **Kelas**: KH001
- **Paket Soal**: Paket 2 — Personal Expense Tracker

## Ketentuan NIM Genap yang Diterapkan
1. Identitas UI (AppBar): Judul AppBar diakhiri `' - 20250801060'`.
2. Layout Tampilan Data: Daftar transaksi menggunakan `GridView.builder` (2 kolom).
3. Thematic Design: Tema utama bernuansa Biru / Indigo (`Colors.indigo` & `Colors.blue`) dengan fitur switch Light Mode / Dark Mode pada AppBar.
4. Bahasa Default (i18n / l10n): Bahasa awal saat aplikasi dibuka adalah **Bahasa Indonesia (`id`)**, dengan tombol pengubah ke **Bahasa Inggris (`en`)** menggunakan `app_id.arb` & `app_en.arb`.
5. Data Uji Input (POST): Setiap data baru yang dikirim melalui HTTP POST otomatis mencantumkan NIM `20250801060` pada judul transaksi.

## Fitur & 5 Halaman Inti
1. Halaman Splash / Onboarding (`lib/pages/splash_page.dart`)
2. Halaman Utama Daftar Pengeluaran (`lib/pages/home_page.dart`)
3. Halaman Tambah Pengeluaran Baru + LBS (`lib/pages/add_expense_page.dart`)
4. Halaman Detail Pengeluaran (`lib/pages/detail_expense_page.dart`)
5. Halaman Laporan & Pengaturan (`lib/pages/report_settings_page.dart`)

## Cara Menjalankan & Pengujian
```bash
flutter pub get
flutter gen-l10n
flutter test
flutter run
flutter build apk --release
```


