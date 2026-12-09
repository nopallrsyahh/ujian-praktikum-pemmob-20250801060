import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/expense.dart';

class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// GET 5 data pengeluaran awal dari JSONPlaceholder.
  Future<List<Expense>> fetchInitialExpenses() async {
    final response = await _client
        .get(Uri.parse(AppConstants.getExpensesUrl))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
      return decoded
          .map((item) => Expense.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load expenses (HTTP ${response.statusCode})');
    }
  }

  /// POST pengeluaran baru ke JSONPlaceholder.
  /// Sesuai aturan NIM Genap: mencantumkan NIM pada judul/nama.
  Future<Expense> createExpense({
    required String title,
    required int amount,
    required double latitude,
    required double longitude,
  }) async {
    final String formattedTitle = title.contains(AppConstants.studentNim)
        ? title
        : '$title - ${AppConstants.studentNim}';

    final Map<String, dynamic> payload = {
      'title': formattedTitle,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };

    final response = await _client
        .post(
          Uri.parse(AppConstants.postExpenseUrl),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 201 || response.statusCode == 200) {
      final Map<String, dynamic> decoded =
          jsonDecode(response.body) as Map<String, dynamic>;
      // Gunakan ID unik lokal jika JSONPlaceholder mengembalikan ID statis 101
      final int uniqueId = DateTime.now().millisecondsSinceEpoch % 1000000;
      return Expense(
        id: (decoded['id'] as num?)?.toInt() == 101
            ? uniqueId
            : (decoded['id'] as num?)?.toInt() ?? uniqueId,
        title: formattedTitle,
        amount: amount,
        latitude: latitude,
        longitude: longitude,
        isSimulated: false,
      );
    } else {
      throw Exception('Failed to create expense (HTTP ${response.statusCode})');
    }
  }

  /// DELETE pengeluaran berdasarkan ID item.
  Future<bool> deleteExpense(int id) async {
    final response = await _client
        .delete(Uri.parse(AppConstants.deleteExpenseUrl(id)))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    } else {
      throw Exception('Failed to delete expense (HTTP ${response.statusCode})');
    }
  }
}
