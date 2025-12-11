enum BillStatus {
  pending,
  paid,
  overdue,
}

class BillModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final double amount;
  final DateTime dueDate;
  final BillStatus status;
  final String? category;
  final String? paymentMethod;
  final DateTime? paidDate;
  final String? receiptUrl;

  BillModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.amount,
    required this.dueDate,
    this.status = BillStatus.pending,
    this.category,
    this.paymentMethod,
    this.paidDate,
    this.receiptUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'amount': amount,
      'dueDate': dueDate.toIso8601String(),
      'status': status.toString().split('.').last,
      'category': category,
      'paymentMethod': paymentMethod,
      'paidDate': paidDate?.toIso8601String(),
      'receiptUrl': receiptUrl,
    };
  }

  factory BillModel.fromMap(Map<String, dynamic> map) {
    return BillModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      amount: (map['amount'] ?? 0.0).toDouble(),
      dueDate: DateTime.parse(map['dueDate']),
      status: BillStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => BillStatus.pending,
      ),
      category: map['category'],
      paymentMethod: map['paymentMethod'],
      paidDate: map['paidDate'] != null ? DateTime.parse(map['paidDate']) : null,
      receiptUrl: map['receiptUrl'],
    );
  }
}

