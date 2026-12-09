import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../l10n/app_localizations.dart';
import '../models/expense.dart';
import '../utils/currency_formatter.dart';

class ReportSettingsPage extends StatelessWidget {
  final List<Expense> expenses;
  final bool isDarkMode;
  final Locale currentLocale;
  final ValueChanged<bool> onToggleTheme;
  final ValueChanged<Locale> onChangeLocale;

  const ReportSettingsPage({
    super.key,
    required this.expenses,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onChangeLocale,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final int totalAmount = Expense.calculateTotalExpense(expenses);
    final int totalCount = expenses.length;
    final int averageAmount = totalCount > 0 ? totalAmount ~/ totalCount : 0;
    final int simulatedCount = expenses.where((e) => e.isSimulated).length;
    final int userCount = expenses.where((e) => !e.isSimulated).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.reportAndSettings} - ${AppConstants.studentNim}'),
        actions: [
          Row(
            children: [
              Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
                size: 20,
              ),
              Switch(
                value: isDarkMode,
                onChanged: onToggleTheme,
                activeColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Bagian Rekapitulasi Pengeluaran
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bar_chart, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        l10n.expenseSummary,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _buildMetricRow(
                    l10n.totalExpense,
                    CurrencyFormatter.formatRupiah(totalAmount),
                  ),
                  const SizedBox(height: 8),
                  _buildMetricRow(
                    l10n.totalTransactions,
                    '$totalCount',
                  ),
                  const SizedBox(height: 8),
                  _buildMetricRow(
                    l10n.averageExpense,
                    CurrencyFormatter.formatRupiah(averageAmount),
                  ),
                  const SizedBox(height: 8),
                  _buildMetricRow(
                    l10n.simulatedCount,
                    '$simulatedCount',
                  ),
                  const SizedBox(height: 8),
                  _buildMetricRow(
                    l10n.userCount,
                    '$userCount',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Bagian Pengaturan Bahasa & Tema
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.language,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<String>(
                    segments: [
                      ButtonSegment<String>(
                        value: 'id',
                        label: Text(l10n.indonesian),
                        icon: const Icon(Icons.language),
                      ),
                      ButtonSegment<String>(
                        value: 'en',
                        label: Text(l10n.english),
                        icon: const Icon(Icons.translate),
                      ),
                    ],
                    selected: {currentLocale.languageCode},
                    onSelectionChanged: (Set<String> selected) {
                      onChangeLocale(Locale(selected.first));
                    },
                  ),
                  const Divider(height: 24),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary: Icon(
                      isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    ),
                    title: Text(l10n.darkMode),
                    value: isDarkMode,
                    onChanged: onToggleTheme,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Bagian Profil Mahasiswa
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.school, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        l10n.studentProfile,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _buildMetricRow(l10n.studentName, AppConstants.studentName),
                  const SizedBox(height: 8),
                  _buildMetricRow(l10n.studentNim, AppConstants.studentNim),
                  const SizedBox(height: 8),
                  _buildMetricRow(l10n.nimCategory, AppConstants.nimCategory),
                  const SizedBox(height: 8),
                  _buildMetricRow(l10n.examPackage, AppConstants.examPackage),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
