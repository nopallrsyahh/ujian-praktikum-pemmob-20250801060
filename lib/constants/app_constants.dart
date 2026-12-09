class AppConstants {
  static const String studentName = 'Noval Rasyah Kurnia Putra';
  static const String studentNim = '20250801060';
  static const String nimCategory = 'NIM Genap (Akhir: 0)';
  static const String examPackage = 'Paket 2 - Personal Expense Tracker';

  // Fallback koordinat kampus apabila izin lokasi ditolak emulator/perangkat
  static const double fallbackLatitude = -6.1864;
  static const double fallbackLongitude = 106.7824;

  // Endpoint REST API (JSONPlaceholder)
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String getExpensesUrl = '$baseUrl/posts?_limit=5';
  static const String postExpenseUrl = '$baseUrl/posts';

  static String deleteExpenseUrl(int id) => '$baseUrl/posts/$id';
}
