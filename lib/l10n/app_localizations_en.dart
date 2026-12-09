// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Personal Expense Tracker';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get delete => 'Delete';

  @override
  String get totalExpense => 'Total Expense';

  @override
  String get expenseName => 'Expense Name';

  @override
  String get amount => 'Amount';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterExpenseName => 'Enter expense name';

  @override
  String get enterAmount => 'Enter amount (IDR)';

  @override
  String get startTracking => 'Start Tracking';

  @override
  String get expenseList => 'Expense List';

  @override
  String get reportAndSettings => 'Report & Settings';

  @override
  String get expenseDetail => 'Expense Detail';

  @override
  String get getLocation => 'Get Location (LBS)';

  @override
  String get gettingLocation => 'Getting location...';

  @override
  String get locationCaptured => 'Location captured successfully';

  @override
  String get locationFallback =>
      'Location permission denied, using campus fallback coordinates';

  @override
  String get saveExpense => 'Save Expense';

  @override
  String get emptyNameError => 'Expense name cannot be empty';

  @override
  String get emptyAmountError => 'Amount cannot be empty';

  @override
  String get invalidAmountError => 'Amount must be a number greater than 0';

  @override
  String get simulatedData => 'Simulated Data';

  @override
  String get userData => 'New Entry';

  @override
  String get expenseAddedSuccess => 'Expense added successfully';

  @override
  String get expenseDeletedSuccess => 'Expense deleted successfully';

  @override
  String get noExpenses => 'No expense records yet';

  @override
  String get language => 'Language';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get studentName => 'Full Name';

  @override
  String get studentNim => 'NIM';

  @override
  String get nimCategory => 'NIM Category';

  @override
  String get nimEven => 'Even NIM';

  @override
  String get examPackage => 'Exam Package';

  @override
  String get expenseSummary => 'Expense Summary';

  @override
  String get totalTransactions => 'Total Transactions';

  @override
  String get averageExpense => 'Average Expense';

  @override
  String get simulatedCount => 'Simulated Entries';

  @override
  String get userCount => 'User Entries';

  @override
  String get refreshData => 'Refresh Data';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get nimAutoNote =>
      'NIM 20250801060 will be automatically included in the POST title';

  @override
  String get apiError => 'Failed to reach server, showing local data';

  @override
  String get confirmDelete => 'Delete Expense?';

  @override
  String get confirmDeleteMessage =>
      'Are you sure you want to delete this expense record?';

  @override
  String get cancel => 'Cancel';
}
