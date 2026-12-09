import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/expense.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';
import 'add_expense_page.dart';
import 'detail_expense_page.dart';
import 'home_page.dart';
import 'report_settings_page.dart';

class MainNavigationPage extends StatefulWidget {
  final bool isDarkMode;
  final Locale currentLocale;
  final ValueChanged<bool> onToggleTheme;
  final ValueChanged<Locale> onChangeLocale;
  final ApiService? apiService;
  final StorageService? storageService;
  final LocationService? locationService;

  const MainNavigationPage({
    super.key,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onChangeLocale,
    this.apiService,
    this.storageService,
    this.locationService,
  });

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  late final ApiService _apiService;
  late final StorageService _storageService;
  late final LocationService _locationService;

  int _selectedIndex = 0;
  bool _isLoading = true;
  List<Expense> _expenses = [];

  @override
  void initState() {
    super.initState();
    _apiService = widget.apiService ?? ApiService();
    _storageService = widget.storageService ?? StorageService();
    _locationService = widget.locationService ?? LocationService();
    _initializeExpenses();
  }

  /// Alur sinkronisasi: muat data tersimpan di expenses.json terlebih dahulu;
  /// jika masih kosong, ambil 5 data awal melalui API GET lalu simpan.
  Future<void> _initializeExpenses() async {
    setState(() => _isLoading = true);
    try {
      final localExpenses = await _storageService.loadExpenses();
      if (localExpenses.isNotEmpty) {
        if (!mounted) return;
        setState(() {
          _expenses = localExpenses;
          _isLoading = false;
        });
        return;
      }

      final remoteExpenses = await _apiService.fetchInitialExpenses();
      await _storageService.saveExpenses(remoteExpenses);
      if (!mounted) return;
      setState(() {
        _expenses = remoteExpenses;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final l10n = AppLocalizations.of(context);
      if (l10n != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.apiError)),
        );
      }
    }
  }

  Future<void> _refreshFromApi() async {
    setState(() => _isLoading = true);
    try {
      final remoteExpenses = await _apiService.fetchInitialExpenses();
      final userCreated = _expenses.where((e) => !e.isSimulated).toList();
      final combined = [...userCreated, ...remoteExpenses];
      await _storageService.saveExpenses(combined);
      if (!mounted) return;
      setState(() {
        _expenses = combined;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final l10n = AppLocalizations.of(context);
      if (l10n != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.apiError)),
        );
      }
    }
  }

  Future<void> _navigateToAddExpense() async {
    final result = await Navigator.of(context).push<AddExpenseResult>(
      MaterialPageRoute(
        builder: (_) => AddExpensePage(locationService: _locationService),
      ),
    );

    if (result == null || !mounted) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _isLoading = true);
    try {
      final created = await _apiService.createExpense(
        title: result.title,
        amount: result.amount,
        latitude: result.latitude,
        longitude: result.longitude,
      );
      final updated = [created, ..._expenses];
      await _storageService.saveExpenses(updated);

      if (!mounted) return;
      setState(() {
        _expenses = updated;
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expenseAddedSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.apiError)),
      );
    }
  }

  Future<void> _deleteExpense(Expense expense) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);

    try {
      await _apiService.deleteExpense(expense.id);
    } catch (_) {
      // Tetap lanjutkan penghapusan lokal jika API offline
    }

    final updated = _expenses.where((e) => e.id != expense.id).toList();
    await _storageService.saveExpenses(updated);

    if (!mounted) return;
    setState(() {
      _expenses = updated;
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.expenseDeletedSuccess)),
    );
  }

  void _navigateToDetail(Expense expense) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailExpensePage(
          expense: expense,
          onDelete: () => _deleteExpense(expense),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final pages = [
      HomePage(
        expenses: _expenses,
        isLoading: _isLoading,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onAddPressed: _navigateToAddExpense,
        onTapExpense: _navigateToDetail,
        onDeleteExpense: _deleteExpense,
        onRefresh: _refreshFromApi,
      ),
      ReportSettingsPage(
        expenses: _expenses,
        isDarkMode: widget.isDarkMode,
        currentLocale: widget.currentLocale,
        onToggleTheme: widget.onToggleTheme,
        onChangeLocale: widget.onChangeLocale,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.grid_view_rounded),
            label: l10n.expenseList,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.analytics_outlined),
            label: l10n.reportAndSettings,
          ),
        ],
      ),
    );
  }
}
