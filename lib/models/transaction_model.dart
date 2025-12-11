enum TransactionType {
  income,
  expense,
  topUp,
  billPayment,
}

class TransactionModel {
  final String id;
  final String userId;
  final TransactionType type;
  final double amount;
  final String title;
  final String? description;
  final String? category;
  final DateTime date;
  final String? receiptUrl;
  final String? qrCodeData;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.title,
    this.description,
    this.category,
    required this.date,
    this.receiptUrl,
    this.qrCodeData,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type.toString().split('.').last,
      'amount': amount,
      'title': title,
      'description': description,
      'category': category,
      'date': date.toIso8601String(),
      'receiptUrl': receiptUrl,
      'qrCodeData': qrCodeData,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      type: TransactionType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
        orElse: () => TransactionType.expense,
      ),
      amount: (map['amount'] ?? 0.0).toDouble(),
      title: map['title'] ?? '',
      description: map['description'],
      category: map['category'],
      date: DateTime.parse(map['date']),
      receiptUrl: map['receiptUrl'],
      qrCodeData: map['qrCodeData'],
    );
  }
}

