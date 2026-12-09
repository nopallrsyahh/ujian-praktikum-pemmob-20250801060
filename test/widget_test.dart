import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_expense_tracker/l10n/app_localizations.dart';
import 'package:personal_expense_tracker/models/expense.dart';
import 'package:personal_expense_tracker/pages/home_page.dart';

void main() {
  testWidgets('HomePage menampilkan label Total Pengeluaran dan judul AppBar memuat NIM 20250801060',
      (WidgetTester tester) async {
    final sampleExpenses = [
      const Expense(
        id: 1,
        title: 'Makan Siang - 20250801060',
        amount: 25000,
        latitude: -6.1864,
        longitude: 106.7824,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('id'),
          Locale('en'),
        ],
        home: HomePage(
          expenses: sampleExpenses,
          isLoading: false,
          isDarkMode: false,
          onToggleTheme: (_) {},
          onAddPressed: () {},
          onTapExpense: (_) {},
          onDeleteExpense: (_) {},
          onRefresh: () {},
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verifikasi label 'Total Pengeluaran' tampil
    expect(find.text('Total Pengeluaran'), findsOneWidget);

    // Verifikasi judul AppBar memuat NIM 20250801060
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.textContaining('20250801060'),
      ),
      findsOneWidget,
    );
  });
}
