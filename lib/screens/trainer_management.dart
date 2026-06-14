import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import '../models/trainer.dart';

class TrainerManagement extends StatefulWidget {
  const TrainerManagement({super.key});

  @override
  State<TrainerManagement> createState() => _TrainerManagementState();
}

class _TrainerManagementState extends State<TrainerManagement> {
  @override
  void initState() {
    super.initState();
    _loadTrainers();
  }

  void _loadTrainers() {
    context.read<GymProvider>().loadTrainers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trainer Management'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTrainerDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          if (gymProvider.trainers.isEmpty) {
            return const Center(child: Text('No trainers found'));
          }
          return ListView.builder(
            itemCount: gymProvider.trainers.length,
            itemBuilder: (context, index) {
              final trainer = gymProvider.trainers[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: const Icon(Icons.sports_gymnastics, color: Colors.orange),
                  ),
                  title: Text(trainer.name),
                  subtitle: Text('Specialty: ${trainer.specialty}'),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _showEditTrainerDialog(trainer);
                          });
                        },
                        child: const Text('Edit'),
                      ),
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _showDeleteDialog(trainer);
                          });
                        },
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showAddTrainerDialog() {
    final nameController = TextEditingController();
    final specialtyController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Trainer'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: specialtyController,
              decoration: const InputDecoration(labelText: 'Specialty'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  specialtyController.text.isNotEmpty) {
                final trainer = Trainer(
                  id: 0,
                  name: nameController.text,
                  specialty: specialtyController.text,
                );
                context.read<GymProvider>().addTrainer(trainer);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditTrainerDialog(Trainer trainer) {
    final nameController = TextEditingController(text: trainer.name);
    final specialtyController = TextEditingController(text: trainer.specialty);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Trainer'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: specialtyController,
              decoration: const InputDecoration(labelText: 'Specialty'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedTrainer = Trainer(
                id: trainer.id,
                name: nameController.text,
                specialty: specialtyController.text,
              );
              context.read<GymProvider>().updateTrainer(updatedTrainer);
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(Trainer trainer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Trainer'),
        content: Text('Are you sure you want to delete ${trainer.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<GymProvider>().deleteTrainer(trainer.id);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
