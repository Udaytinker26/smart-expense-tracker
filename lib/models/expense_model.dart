class Expense {
  final int? id;
  final double amount;
  final String title;
  final String category;
  final String date;

  Expense({
    this.id,
    required this.amount,
    required this.title,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'title': title,
      'category': category,
      'date': date,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      amount: map['amount'],
      title: map['title'],
      category: map['category'],
      date: map['date'],
    );
  }
}
