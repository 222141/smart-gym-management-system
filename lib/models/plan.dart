class Plan {
  final int id;
  final String name;
  final double price;
  final int duration;
  final String description;

  Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.duration,
    required this.description,
  });

  factory Plan.fromMap(Map<dynamic, dynamic> map) {
    return Plan(
      id: map['id'] as int,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      duration: map['duration'] as int,
      description: map['description'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'duration': duration,
      'description': description,
    };
  }
}
