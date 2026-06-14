class Progress {
  final int id;
  final int memberId;
  final double weight;
  final double bmi;
  final String date;

  Progress({
    required this.id,
    required this.memberId,
    required this.weight,
    required this.bmi,
    required this.date,
  });

  factory Progress.fromMap(Map<dynamic, dynamic> map) {
    return Progress(
      id: map['id'] as int,
      memberId: map['memberId'] as int,
      weight: (map['weight'] as num).toDouble(),
      bmi: (map['bmi'] as num).toDouble(),
      date: map['date'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'weight': weight,
      'bmi': bmi,
      'date': date,
    };
  }
}
