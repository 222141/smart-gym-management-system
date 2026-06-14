class Workout {
  final int id;
  final int memberId;
  final String exercise;
  final int sets;
  final int reps;

  Workout({
    required this.id,
    required this.memberId,
    required this.exercise,
    required this.sets,
    required this.reps,
  });

  factory Workout.fromMap(Map<dynamic, dynamic> map) {
    return Workout(
      id: map['id'] as int,
      memberId: map['memberId'] as int,
      exercise: map['exercise'] as String,
      sets: map['sets'] as int,
      reps: map['reps'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'exercise': exercise,
      'sets': sets,
      'reps': reps,
    };
  }
}
