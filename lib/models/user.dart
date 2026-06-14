class User {
  final int id;
  final String email;
  final String password;
  final String role;

  User({
    required this.id,
    required this.email,
    required this.password,
    required this.role,
  });

  factory User.fromMap(Map<dynamic, dynamic> map) {
    return User(
      id: map['id'] as int,
      email: map['email'] as String,
      password: map['password'] as String,
      role: map['role'] as String,
    );
  }
}
