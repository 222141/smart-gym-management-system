import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import '../models/member.dart';
import 'qr_code_screen.dart';

class MemberManagement extends StatefulWidget {
  const MemberManagement({super.key});

  @override
  State<MemberManagement> createState() => _MemberManagementState();
}

class _MemberManagementState extends State<MemberManagement> {
  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  void _loadMembers() {
    context.read<GymProvider>().loadMembers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Member Management'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddMemberDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          if (gymProvider.members.isEmpty) {
            return const Center(child: Text('No members found'));
          }
          return ListView.builder(
            itemCount: gymProvider.members.length,
            itemBuilder: (context, index) {
              final member = gymProvider.members[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: const Icon(Icons.person, color: Colors.blue),
                  ),
                  title: Text(member.name),
                  subtitle: Text('Phone: ${member.phone}'),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => QRCodeScreen(member: member),
                              ),
                            );
                          });
                        },
                        child: const Text('QR Code'),
                      ),
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _showEditMemberDialog(member);
                          });
                        },
                        child: const Text('Edit'),
                      ),
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            _showDeleteDialog(member);
                          });
                        },
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                  onTap: () {
                    _showMemberDetails(member);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showMemberDetails(Member member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(member.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Phone', member.phone),
            _buildDetailRow('Weight', '${member.weight} kg'),
            _buildDetailRow('Height', '${member.height} cm'),
            _buildDetailRow('BMI', member.calculateBMI().toStringAsFixed(2)),
            _buildDetailRow('Status', member.status),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAddMemberDialog() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final weightController = TextEditingController();
    final heightController = TextEditingController();
    String status = 'active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Member'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Weight (kg)'),
              ),
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Height (cm)'),
              ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: status,
                items: const [
                  DropdownMenuItem(value: 'active', child: Text('Active')),
                  DropdownMenuItem(value: 'inactive', child: Text('Inactive')),
                ],
                onChanged: (value) {
                  status = value ?? 'active';
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  phoneController.text.isNotEmpty &&
                  weightController.text.isNotEmpty &&
                  heightController.text.isNotEmpty) {
                final member = Member(
                  id: 0,
                  name: nameController.text,
                  phone: phoneController.text,
                  weight: double.parse(weightController.text),
                  height: double.parse(heightController.text),
                  status: status,
                );
                context.read<GymProvider>().addMember(member);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditMemberDialog(Member member) {
    final nameController = TextEditingController(text: member.name);
    final phoneController = TextEditingController(text: member.phone);
    final weightController = TextEditingController(text: member.weight.toString());
    final heightController = TextEditingController(text: member.height.toString());
    String status = member.status;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Member'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Weight (kg)'),
              ),
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Height (cm)'),
              ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: status,
                items: const [
                  DropdownMenuItem(value: 'active', child: Text('Active')),
                  DropdownMenuItem(value: 'inactive', child: Text('Inactive')),
                ],
                onChanged: (value) {
                  status = value ?? 'active';
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedMember = Member(
                id: member.id,
                name: nameController.text,
                phone: phoneController.text,
                weight: double.parse(weightController.text),
                height: double.parse(heightController.text),
                status: status,
              );
              context.read<GymProvider>().updateMember(updatedMember);
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(Member member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Member'),
        content: Text('Are you sure you want to delete ${member.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<GymProvider>().deleteMember(member.id);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
