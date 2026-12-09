// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pelacak Pengeluaran Pribadi';

  @override
  String get addExpense => 'Tambah Pengeluaran';

  @override
  String get delete => 'Hapus';

  @override
  String get totalExpense => 'Total Pengeluaran';

  @override
  String get expenseName => 'Nama Pengeluaran';

  @override
  String get amount => 'Nominal';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterExpenseName => 'Masukkan nama pengeluaran';

  @override
  String get enterAmount => 'Masukkan nominal (Rp)';

  @override
  String get startTracking => 'Mulai Pencatatan';

  @override
  String get expenseList => 'Daftar Pengeluaran';

  @override
  String get reportAndSettings => 'Laporan & Pengaturan';

  @override
  String get expenseDetail => 'Detail Pengeluaran';

  @override
  String get getLocation => 'Ambil Titik Lokasi (LBS)';

  @override
  String get gettingLocation => 'Mengambil lokasi...';

  @override
  String get locationCaptured => 'Lokasi berhasil diambil';

  @override
  String get locationFallback =>
      'Izin lokasi ditolak, menggunakan koordinat fallback kampus';

  @override
  String get saveExpense => 'Simpan Pengeluaran';

  @override
  String get emptyNameError => 'Nama pengeluaran tidak boleh kosong';

  @override
  String get emptyAmountError => 'Nominal tidak boleh kosong';

  @override
  String get invalidAmountError => 'Nominal harus berupa angka lebih dari 0';

  @override
  String get simulatedData => 'Data Simulasi';

  @override
  String get userData => 'Data Baru';

  @override
  String get expenseAddedSuccess => 'Pengeluaran berhasil ditambahkan';

  @override
  String get expenseDeletedSuccess => 'Pengeluaran berhasil dihapus';

  @override
  String get noExpenses => 'Belum ada catatan pengeluaran';

  @override
  String get language => 'Bahasa';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get english => 'Inggris';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get studentName => 'Nama Lengkap';

  @override
  String get studentNim => 'NIM';

  @override
  String get nimCategory => 'Kategori NIM';

  @override
  String get nimEven => 'NIM Genap';

  @override
  String get examPackage => 'Paket Soal';

  @override
  String get expenseSummary => 'Rekapitulasi Pengeluaran';

  @override
  String get totalTransactions => 'Total Transaksi';

  @override
  String get averageExpense => 'Rata-rata Pengeluaran';

  @override
  String get simulatedCount => 'Jumlah Data Simulasi';

  @override
  String get userCount => 'Jumlah Data Input';

  @override
  String get refreshData => 'Muat Ulang Data';

  @override
  String get coordinates => 'Koordinat';

  @override
  String get latitude => 'Lintang';

  @override
  String get longitude => 'Bujur';

  @override
  String get nimAutoNote =>
      'NIM 20250801060 akan otomatis dicantumkan pada judul data POST';

  @override
  String get apiError => 'Gagal terhubung ke server, menampilkan data lokal';

  @override
  String get confirmDelete => 'Hapus Pengeluaran?';

  @override
  String get confirmDeleteMessage =>
      'Apakah Anda yakin ingin menghapus catatan pengeluaran ini?';

  @override
  String get cancel => 'Batal';
}
