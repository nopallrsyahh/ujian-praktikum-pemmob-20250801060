class Expense {
  final int id;
  final String title;
  final int amount;
  final double latitude;
  final double longitude;
  final bool isSimulated;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.latitude,
    required this.longitude,
    this.isSimulated = false,
  });

  /// Mengonversi JSON dari REST API atau penyimpanan lokal menjadi objek Expense.
  /// Jika field 'amount' tidak tersedia (data dari JSONPlaceholder), gunakan
  /// nilai simulasi amount = id * 10000 dan tandai sebagai data simulasi.
  factory Expense.fromJson(Map<String, dynamic> json) {
    final int parsedId = (json['id'] as num?)?.toInt() ?? 0;
    final bool hasAmount = json['amount'] != null;

    final int parsedAmount = hasAmount
        ? (json['amount'] as num).toInt()
        : parsedId * 10000;

    final bool simulated = json['isSimulated'] as bool? ?? !hasAmount;

    return Expense(
      id: parsedId,
      title: (json['title'] as String?) ?? '',
      amount: parsedAmount,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      isSimulated: simulated,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'isSimulated': isSimulated,
    };
  }

  Expense copyWith({
    int? id,
    String? title,
    int? amount,
    double? latitude,
    double? longitude,
    bool? isSimulated,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }

  /// Menghitung total seluruh nominal pengeluaran dari daftar Expense.
  static int calculateTotalExpense(List<Expense> expenses) {
    return expenses.fold<int>(0, (sum, item) => sum + item.amount);
  }
}
