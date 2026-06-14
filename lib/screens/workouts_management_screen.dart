import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import '../models/workout.dart';

class WorkoutsManagementScreen extends StatefulWidget {
  const WorkoutsManagementScreen({super.key});

  @override
  State<WorkoutsManagementScreen> createState() =>
      _WorkoutsManagementScreenState();
}

class _WorkoutsManagementScreenState extends State<WorkoutsManagementScreen> {
  int? _selectedMemberId;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final gymProvider = context.read<GymProvider>();
    gymProvider.loadMembers();
    gymProvider.loadWorkouts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Management'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddWorkoutDialog();
        },
        tooltip: 'Add Workout',
        child: const Icon(Icons.add),
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.blue.shade50,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Filter by Member',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButton<int?>(
                      value: _selectedMemberId,
                      hint: const Text('Show all members'),
                      isExpanded: true,
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('Show all members'),
                        ),
                        ...gymProvider.members.map(
                          (member) => DropdownMenuItem(
                            value: member.id,
                            child: Text(
                              '${member.name} (ID: ${member.id})',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedMemberId = value;
                        });
                        if (value == null) {
                          gymProvider.loadWorkouts();
                        } else {
                          gymProvider.loadWorkouts(memberId: value);
                        }
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: gymProvider.workouts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.fitness_center,
                              size: 48,
                              color: Colors.grey.shade300,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _selectedMemberId == null
                                  ? 'No workouts assigned'
                                  : 'No workouts for this member',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: gymProvider.workouts.length,
                        itemBuilder: (context, index) {
                          final workout = gymProvider.workouts[index];
                          return Card(
                            elevation: 1,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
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
                                contentPadding: const EdgeInsets.all(12),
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
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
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
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade100,
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            '${workout.sets} sets',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.green.shade100,
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            '${workout.reps} reps',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Member ID: ${workout.memberId}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddWorkoutDialog() {
    final exerciseController = TextEditingController();
    final setsController = TextEditingController();
    final repsController = TextEditingController();
    int? selectedMemberId;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Workout'),
          content: Consumer<GymProvider>(
            builder: (context, gymProvider, _) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButton<int?>(
                      value: selectedMemberId,
                      hint: const Text('Select member...'),
                      isExpanded: true,
                      items: gymProvider.members
                          .map(
                            (member) => DropdownMenuItem(
                              value: member.id,
                              child: Text(member.name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedMemberId = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: exerciseController,
                      decoration: const InputDecoration(
                        labelText: 'Exercise Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: setsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Sets',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: repsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Reps',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedMemberId != null &&
                    exerciseController.text.isNotEmpty &&
                    setsController.text.isNotEmpty &&
                    repsController.text.isNotEmpty) {
                  final workout = Workout(
                    id: 0,
                    memberId: selectedMemberId!,
                    exercise: exerciseController.text,
                    sets: int.parse(setsController.text),
                    reps: int.parse(repsController.text),
                  );
                  context.read<GymProvider>().addWorkout(workout);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Workout added successfully!')),
                  );
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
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
