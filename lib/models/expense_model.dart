class Expense {
  final String id;
  final double amount;
  final String category;
  final String date;
  final String note;
  final String paymentMethod;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    required this.paymentMethod,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'date': date,
      'note': note,
      'paymentMethod': paymentMethod,
    };
  }

  factory Expense.fromMap(Map<dynamic, dynamic> map) {
    return Expense(
      id: map['id'],
      amount: map['amount'].toDouble(),
      category: map['category'],
      date: map['date'],
      note: map['note'],
      paymentMethod: map['paymentMethod'],
    );
  }
}