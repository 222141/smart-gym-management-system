import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/gym_provider.dart';
import 'member_management.dart';
import 'trainer_management.dart';
import 'payments_screen.dart';
import 'membership_plans_screen.dart';
import 'member_plan_assignment_screen.dart';
import 'workouts_management_screen.dart';
import 'login_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final gymProvider = context.read<GymProvider>();
    gymProvider.loadDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Center(
                  child: Text(
                    'Dashboard Overview',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _buildStatCard(
                      'Total Members',
                      gymProvider.totalMembers.toString(),
                      Colors.blue,
                      Icons.people,
                    ),
                    _buildStatCard(
                      'Active Members',
                      gymProvider.activeMembers.toString(),
                      Colors.green,
                      Icons.verified_user,
                    ),
                    _buildStatCard(
                      'Trainers',
                      gymProvider.trainersCount.toString(),
                      Colors.orange,
                      Icons.sports_gymnastics,
                    ),
                    _buildStatCard(
                      'Total Payments',
                      'Rs ${gymProvider.totalPayments.toStringAsFixed(2)}',
                      Colors.purple,
                      Icons.attach_money,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'Management',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                _buildMenuButton(
                  'Member Management',
                  Icons.people,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MemberManagement()),
                    );
                  },
                ),
                _buildMenuButton(
                  'Trainer Management',
                  Icons.sports_gymnastics,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const TrainerManagement()),
                    );
                  },
                ),
                _buildMenuButton(
                  'Workouts',
                  Icons.fitness_center,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const WorkoutsManagementScreen()),
                    );
                  },
                ),
                _buildMenuButton(
                  'Payments',
                  Icons.attach_money,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PaymentsScreen()),
                    );
                  },
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Membership Management',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                _buildMenuButton(
                  'Manage Plans',
                  Icons.card_giftcard,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MembershipPlansScreen()),
                    );
                  },
                ),
                _buildMenuButton(
                  'Assign Plans to Members',
                  Icons.assignment,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MemberPlanAssignmentScreen()),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(String title, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
