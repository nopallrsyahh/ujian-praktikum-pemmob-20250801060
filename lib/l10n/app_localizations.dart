import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id')
  ];

  /// No description provided for @appTitle.
  ///
  /// In id, this message translates to:
  /// **'Pelacak Pengeluaran Pribadi'**
  String get appTitle;

  /// No description provided for @addExpense.
  ///
  /// In id, this message translates to:
  /// **'Tambah Pengeluaran'**
  String get addExpense;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @totalExpense.
  ///
  /// In id, this message translates to:
  /// **'Total Pengeluaran'**
  String get totalExpense;

  /// No description provided for @expenseName.
  ///
  /// In id, this message translates to:
  /// **'Nama Pengeluaran'**
  String get expenseName;

  /// No description provided for @amount.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get amount;

  /// No description provided for @location.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// No description provided for @darkMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Gelap'**
  String get darkMode;

  /// No description provided for @enterExpenseName.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama pengeluaran'**
  String get enterExpenseName;

  /// No description provided for @enterAmount.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nominal (Rp)'**
  String get enterAmount;

  /// No description provided for @startTracking.
  ///
  /// In id, this message translates to:
  /// **'Mulai Pencatatan'**
  String get startTracking;

  /// No description provided for @expenseList.
  ///
  /// In id, this message translates to:
  /// **'Daftar Pengeluaran'**
  String get expenseList;

  /// No description provided for @reportAndSettings.
  ///
  /// In id, this message translates to:
  /// **'Laporan & Pengaturan'**
  String get reportAndSettings;

  /// No description provided for @expenseDetail.
  ///
  /// In id, this message translates to:
  /// **'Detail Pengeluaran'**
  String get expenseDetail;

  /// No description provided for @getLocation.
  ///
  /// In id, this message translates to:
  /// **'Ambil Titik Lokasi (LBS)'**
  String get getLocation;

  /// No description provided for @gettingLocation.
  ///
  /// In id, this message translates to:
  /// **'Mengambil lokasi...'**
  String get gettingLocation;

  /// No description provided for @locationCaptured.
  ///
  /// In id, this message translates to:
  /// **'Lokasi berhasil diambil'**
  String get locationCaptured;

  /// No description provided for @locationFallback.
  ///
  /// In id, this message translates to:
  /// **'Izin lokasi ditolak, menggunakan koordinat fallback kampus'**
  String get locationFallback;

  /// No description provided for @saveExpense.
  ///
  /// In id, this message translates to:
  /// **'Simpan Pengeluaran'**
  String get saveExpense;

  /// No description provided for @emptyNameError.
  ///
  /// In id, this message translates to:
  /// **'Nama pengeluaran tidak boleh kosong'**
  String get emptyNameError;

  /// No description provided for @emptyAmountError.
  ///
  /// In id, this message translates to:
  /// **'Nominal tidak boleh kosong'**
  String get emptyAmountError;

  /// No description provided for @invalidAmountError.
  ///
  /// In id, this message translates to:
  /// **'Nominal harus berupa angka lebih dari 0'**
  String get invalidAmountError;

  /// No description provided for @simulatedData.
  ///
  /// In id, this message translates to:
  /// **'Data Simulasi'**
  String get simulatedData;

  /// No description provided for @userData.
  ///
  /// In id, this message translates to:
  /// **'Data Baru'**
  String get userData;

  /// No description provided for @expenseAddedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran berhasil ditambahkan'**
  String get expenseAddedSuccess;

  /// No description provided for @expenseDeletedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran berhasil dihapus'**
  String get expenseDeletedSuccess;

  /// No description provided for @noExpenses.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan pengeluaran'**
  String get noExpenses;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @indonesian.
  ///
  /// In id, this message translates to:
  /// **'Indonesia'**
  String get indonesian;

  /// No description provided for @english.
  ///
  /// In id, this message translates to:
  /// **'Inggris'**
  String get english;

  /// No description provided for @studentProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil Mahasiswa'**
  String get studentProfile;

  /// No description provided for @studentName.
  ///
  /// In id, this message translates to:
  /// **'Nama Lengkap'**
  String get studentName;

  /// No description provided for @studentNim.
  ///
  /// In id, this message translates to:
  /// **'NIM'**
  String get studentNim;

  /// No description provided for @nimCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori NIM'**
  String get nimCategory;

  /// No description provided for @nimEven.
  ///
  /// In id, this message translates to:
  /// **'NIM Genap'**
  String get nimEven;

  /// No description provided for @examPackage.
  ///
  /// In id, this message translates to:
  /// **'Paket Soal'**
  String get examPackage;

  /// No description provided for @expenseSummary.
  ///
  /// In id, this message translates to:
  /// **'Rekapitulasi Pengeluaran'**
  String get expenseSummary;

  /// No description provided for @totalTransactions.
  ///
  /// In id, this message translates to:
  /// **'Total Transaksi'**
  String get totalTransactions;

  /// No description provided for @averageExpense.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata Pengeluaran'**
  String get averageExpense;

  /// No description provided for @simulatedCount.
  ///
  /// In id, this message translates to:
  /// **'Jumlah Data Simulasi'**
  String get simulatedCount;

  /// No description provided for @userCount.
  ///
  /// In id, this message translates to:
  /// **'Jumlah Data Input'**
  String get userCount;

  /// No description provided for @refreshData.
  ///
  /// In id, this message translates to:
  /// **'Muat Ulang Data'**
  String get refreshData;

  /// No description provided for @coordinates.
  ///
  /// In id, this message translates to:
  /// **'Koordinat'**
  String get coordinates;

  /// No description provided for @latitude.
  ///
  /// In id, this message translates to:
  /// **'Lintang'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In id, this message translates to:
  /// **'Bujur'**
  String get longitude;

  /// No description provided for @nimAutoNote.
  ///
  /// In id, this message translates to:
  /// **'NIM 20250801060 akan otomatis dicantumkan pada judul data POST'**
  String get nimAutoNote;

  /// No description provided for @apiError.
  ///
  /// In id, this message translates to:
  /// **'Gagal terhubung ke server, menampilkan data lokal'**
  String get apiError;

  /// No description provided for @confirmDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus Pengeluaran?'**
  String get confirmDelete;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In id, this message translates to:
  /// **'Apakah Anda yakin ingin menghapus catatan pengeluaran ini?'**
  String get confirmDeleteMessage;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
