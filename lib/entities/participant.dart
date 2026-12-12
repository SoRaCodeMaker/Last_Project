class Participant {
  final String id;
  final String name;
  final int colorValue;
  final double paidAmount;

  const Participant({
    required this.id,
    required this.name,
    required this.colorValue,
    this.paidAmount = 0.0,
  });

  Participant copyWith({String? name, int? colorValue, double? paidAmount}) {
    return Participant(
      id: id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      paidAmount: paidAmount ?? this.paidAmount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'colorValue': colorValue,
      'paidAmount': paidAmount,
    };
  }

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'] as String,
      name: json['name'] as String,
      colorValue: json['colorValue'] as int,
      paidAmount: (json['paidAmount'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
