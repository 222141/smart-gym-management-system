class Member {
  final int id;
  final String name;
  final String phone;
  final double weight;
  final double height;
  final String status;

  Member({
    required this.id,
    required this.name,
    required this.phone,
    required this.weight,
    required this.height,
    required this.status,
  });

  factory Member.fromMap(Map<dynamic, dynamic> map) {
    return Member(
      id: map['id'] as int,
      name: map['name'] as String,
      phone: map['phone'] as String,
      weight: (map['weight'] as num).toDouble(),
      height: (map['height'] as num).toDouble(),
      status: map['status'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'weight': weight,
      'height': height,
      'status': status,
    };
  }

  double calculateBMI() {
    return weight / ((height / 100) * (height / 100));
  }
}
