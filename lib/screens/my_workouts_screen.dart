import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';

class MyWorkoutsScreen extends StatefulWidget {
  final int memberId;
  final String memberName;

  const MyWorkoutsScreen({
    super.key,
    required this.memberId,
    required this.memberName,
  });

  @override
  State<MyWorkoutsScreen> createState() => _MyWorkoutsScreenState();
}

class _MyWorkoutsScreenState extends State<MyWorkoutsScreen> {
  @override
  void initState() {
    super.initState();
    _loadWorkouts();
  }

  void _loadWorkouts() {
    context.read<GymProvider>().loadWorkouts(memberId: widget.memberId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Workouts'),
        centerTitle: true,
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          if (gymProvider.workouts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.fitness_center,
                    size: 64,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No workouts assigned yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Contact your trainer to get your\nworkout plan',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: gymProvider.workouts.length,
            itemBuilder: (context, index) {
              final workout = gymProvider.workouts[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border(
                      left: BorderSide(
                        color: _getExerciseColor(workout.exercise),
                        width: 4,
                      ),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _getExerciseColor(workout.exercise)
                            .withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          _getExerciseEmoji(workout.exercise),
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    title: Text(
                      workout.exercise,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '${workout.sets} sets',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '${workout.reps} reps',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Color _getExerciseColor(String exercise) {
    final lower = exercise.toLowerCase();
    if (lower.contains('yoga') || lower.contains('stretch')) {
      return Colors.purple;
    } else if (lower.contains('cardio') ||
        lower.contains('run') ||
        lower.contains('cycling')) {
      return Colors.red;
    } else if (lower.contains('pull') || lower.contains('push')) {
      return Colors.orange;
    } else {
      return Colors.blue;
    }
  }

  String _getExerciseEmoji(String exercise) {
    final lower = exercise.toLowerCase();
    if (lower.contains('yoga')) {
      return '🧘';
    } else if (lower.contains('bench') || lower.contains('press')) {
      return '🏋️';
    } else if (lower.contains('squat')) {
      return '🦵';
    } else if (lower.contains('deadlift')) {
      return '💪';
    } else if (lower.contains('pull')) {
      return '⬆️';
    } else if (lower.contains('run') || lower.contains('cardio')) {
      return '🏃';
    } else if (lower.contains('cycling')) {
      return '🚴';
    }
    return '💪';
  }
}
