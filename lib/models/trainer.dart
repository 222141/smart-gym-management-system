class Trainer {
  final int id;
  final String name;
  final String specialty;

  Trainer({
    required this.id,
    required this.name,
    required this.specialty,
  });

  factory Trainer.fromMap(Map<dynamic, dynamic> map) {
    return Trainer(
      id: map['id'] as int,
      name: map['name'] as String,
      specialty: map['specialty'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
    };
  }
}
