import 'package:flutter_test/flutter_test.dart';
import 'package:personal_expense_tracker/models/expense.dart';

void main() {
  group('Expense Total Calculation Unit Test', () {
    test('Menghitung total pengeluaran saat item ditambah maupun dihapus', () {
      final List<Expense> expenses = [
        const Expense(
          id: 1,
          title: 'Data Simulasi 1',
          amount: 10000,
          latitude: 0.0,
          longitude: 0.0,
          isSimulated: true,
        ),
        const Expense(
          id: 2,
          title: 'Data Simulasi 2',
          amount: 20000,
          latitude: 0.0,
          longitude: 0.0,
          isSimulated: true,
        ),
      ];

      expect(Expense.calculateTotalExpense(expenses), 30000);

      // Tambah item baru
      expenses.add(
        const Expense(
          id: 3,
          title: 'Kopi - 20250801060',
          amount: 15000,
          latitude: -6.1864,
          longitude: 106.7824,
        ),
      );
      expect(Expense.calculateTotalExpense(expenses), 45000);

      // Hapus item pertama
      expenses.removeAt(0);
      expect(Expense.calculateTotalExpense(expenses), 35000);

      // Daftar kosong
      expenses.clear();
      expect(Expense.calculateTotalExpense(expenses), 0);
    });
  });
}
