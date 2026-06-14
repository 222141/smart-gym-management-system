import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import 'package:intl/intl.dart';

class MemberPlanAssignmentScreen extends StatefulWidget {
  const MemberPlanAssignmentScreen({super.key});

  @override
  State<MemberPlanAssignmentScreen> createState() =>
      _MemberPlanAssignmentScreenState();
}

class _MemberPlanAssignmentScreenState extends State<MemberPlanAssignmentScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final gymProvider = context.read<GymProvider>();
    gymProvider.loadMembers();
    gymProvider.loadPlans();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assign Membership Plans'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAssignPlanDialog();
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
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: Text(member.name),
                  subtitle: Text('ID: ${member.id} | ${member.status}'),
                  onTap: () {
                    _showMemberPlanDialog(member.id, member.name);
                  },
                  trailing: const Icon(Icons.arrow_forward),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showMemberPlanDialog(int memberId, String memberName) {
    final gymProvider = context.read<GymProvider>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Plans for $memberName'),
        content: FutureBuilder<List<Map>>(
          future: gymProvider.getMemberPlans(memberId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 100,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Text('No plans assigned to this member');
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...snapshot.data!.map((plan) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start: ${plan['startDate']}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'End: ${plan['endDate']}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showAssignNewPlanDialog(memberId, memberName);
            },
            child: const Text('Assign Plan'),
          ),
        ],
      ),
    );
  }

  void _showAssignPlanDialog() {
    final gymProvider = context.read<GymProvider>();
    int? selectedMemberId;
    int? selectedPlanId;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Assign Membership Plan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButton<int?>(
                  value: selectedMemberId,
                  hint: const Text('Select Member'),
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
                DropdownButton<int?>(
                  value: selectedPlanId,
                  hint: const Text('Select Plan'),
                  isExpanded: true,
                  items: gymProvider.plans
                      .map(
                        (plan) => DropdownMenuItem(
                          value: plan.id,
                          child: Text('${plan.name} - Rs ${plan.price}'),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPlanId = value;
                    });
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
                if (selectedMemberId != null && selectedPlanId != null) {
                  final now = DateTime.now();
                  final endDate =
                      now.add(const Duration(days: 30)); // Default 30 days
                  gymProvider.assignPlanToMember(
                    selectedMemberId!,
                    selectedPlanId!,
                    DateFormat('yyyy-MM-dd').format(now),
                    DateFormat('yyyy-MM-dd').format(endDate),
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Plan assigned successfully!')),
                  );
                }
              },
              child: const Text('Assign'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAssignNewPlanDialog(int memberId, String memberName) {
    final gymProvider = context.read<GymProvider>();
    int? selectedPlanId;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Assign New Plan'),
          content: DropdownButton<int?>(
            value: selectedPlanId,
            hint: const Text('Select Plan'),
            isExpanded: true,
            items: gymProvider.plans
                .map(
                  (plan) => DropdownMenuItem(
                    value: plan.id,
                    child: Text('${plan.name} - Rs ${plan.price}'),
                  ),
                )
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedPlanId = value;
              });
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedPlanId != null) {
                  final now = DateTime.now();
                  final endDate = now.add(const Duration(days: 30));
                  gymProvider.assignPlanToMember(
                    memberId,
                    selectedPlanId!,
                    DateFormat('yyyy-MM-dd').format(now),
                    DateFormat('yyyy-MM-dd').format(endDate),
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Plan assigned successfully!')),
                  );
                }
              },
              child: const Text('Assign'),
            ),
          ],
        ),
      ),
    );
  }
}
