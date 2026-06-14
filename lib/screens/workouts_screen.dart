import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import '../models/workout.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  int? _selectedMemberId;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    context.read<GymProvider>().loadMembers();
    context.read<GymProvider>().loadWorkouts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workouts'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddWorkoutDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: DropdownButton<int?>(
                  value: _selectedMemberId,
                  hint: const Text('Filter by member...'),
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text('All Members'),
                    ),
                    ...gymProvider.members.map(
                      (member) => DropdownMenuItem(
                        value: member.id,
                        child: Text(member.name),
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
              ),
              Expanded(
                child: gymProvider.workouts.isEmpty
                    ? const Center(child: Text('No workouts found'))
                    : ListView.builder(
                        itemCount: gymProvider.workouts.length,
                        itemBuilder: (context, index) {
                          final workout = gymProvider.workouts[index];
                          return Card(
                            margin: const EdgeInsets.all(8),
                            child: ListTile(
                              leading: Container(
                                margin: const EdgeInsets.only(left: 8),
                                child: const Icon(Icons.fitness_center, color: Colors.purple),
                              ),
                              title: Text(workout.exercise),
                              subtitle: Text(
                                'Sets: ${workout.sets} x Reps: ${workout.reps}',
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
      builder: (context) => AlertDialog(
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
                      selectedMemberId = value;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: exerciseController,
                    decoration: const InputDecoration(labelText: 'Exercise'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: setsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Sets'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Reps'),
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
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
