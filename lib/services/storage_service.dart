import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/expense.dart';

class StorageService {
  static const String _fileName = 'expenses.json';

  Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_fileName');
  }

  /// Memuat daftar Expense yang tersimpan di expenses.json.
  Future<List<Expense>> loadExpenses() async {
    try {
      final file = await _getLocalFile();
      if (!await file.exists()) {
        return [];
      }
      final String contents = await file.readAsString();
      if (contents.trim().isEmpty) {
        return [];
      }
      final List<dynamic> decoded = jsonDecode(contents) as List<dynamic>;
      return decoded
          .map((item) => Expense.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Menyimpan seluruh daftar Expense secara persisten ke expenses.json.
  Future<void> saveExpenses(List<Expense> expenses) async {
    final file = await _getLocalFile();
    final List<Map<String, dynamic>> jsonList =
        expenses.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }
}
