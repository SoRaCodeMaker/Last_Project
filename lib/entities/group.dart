import 'package:flutter_project/entities/expense.dart';

import 'participant.dart';

class Group {
  final String id;
  final String name;
  final List<Participant> participants;
  final List<Expense> expenses;

  const Group({
    required this.id,
    required this.name,
    this.participants = const [],
    this.expenses = const [],
  });

  Group copyWith({
    String? name,
    List<Participant>? participants,
    List<Expense>? expenses,
  }) {
    return Group(
      id: id,
      name: name ?? this.name,
      participants: participants ?? this.participants,
      expenses: expenses ?? this.expenses,
    );
  }

  double get totalSpent {
    return expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double getAmountOwed(String participantId) {
    double owed = 0.0;
    for (var expense in expenses) {
      if (expense.participantIds.contains(participantId)) {
        owed += expense.amount / expense.participantIds.length;
      }
    }
    return owed;
  }

  List<Map<String, dynamic>> getCalculations() {
    return participants.map((p) {
      return {'participant': p, 'owed': getAmountOwed(p.id)};
    }).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'participants': participants.map((p) => p.toJson()).toList(),
      'expenses': expenses.map((e) => e.toJson()).toList(),
    };
  }

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'] as String,
      name: json['name'] as String,
      participants: (json['participants'] as List<dynamic>? ?? [])
          .map((item) => Participant.fromJson(item as Map<String, dynamic>))
          .toList(),
      expenses: (json['expenses'] as List<dynamic>? ?? [])
          .map((item) => Expense.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}
