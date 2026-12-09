import 'package:flutter_test/flutter_test.dart';
import 'package:personal_expense_tracker/models/expense.dart';

void main() {
  group('Expense Model Unit Test', () {
    test('Expense.fromJson mengonversi JSON API dengan nilai simulasi amount = id * 10000', () {
      final Map<String, dynamic> apiJson = {
        'userId': 1,
        'id': 3,
        'title': 'sunt aut facere repellat provident occaecati',
        'body': 'quia et suscipit',
      };

      final expense = Expense.fromJson(apiJson);

      expect(expense.id, 3);
      expect(expense.title, 'sunt aut facere repellat provident occaecati');
      expect(expense.amount, 30000); // 3 * 10000
      expect(expense.latitude, 0.0);
      expect(expense.longitude, 0.0);
      expect(expense.isSimulated, true);
    });

    test('Expense.fromJson dan toJson menjaga data lokal lengkap dengan akurat', () {
      final Map<String, dynamic> localJson = {
        'id': 10,
        'title': 'Makan siang - 20250801060',
        'amount': 25000,
        'latitude': -6.1754,
        'longitude': 106.8272,
        'isSimulated': false,
      };

      final expense = Expense.fromJson(localJson);

      expect(expense.id, 10);
      expect(expense.title, 'Makan siang - 20250801060');
      expect(expense.amount, 25000);
      expect(expense.latitude, -6.1754);
      expect(expense.longitude, 106.8272);
      expect(expense.isSimulated, false);
      expect(expense.toJson(), localJson);
    });
  });
}
