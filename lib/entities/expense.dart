class Expense {
  final String id;
  final String title;
  final double amount;
  final List<String> participantIds;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.participantIds,
  });

  Expense copyWith({
    String? title,
    double? amount,
    List<String>? participantIds,
  }) {
    return Expense(
      id: id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      participantIds: participantIds ?? this.participantIds,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'participantIds': participantIds,
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      participantIds: List<String>.from(json['participantIds'] ?? []),
    );
  }
}
