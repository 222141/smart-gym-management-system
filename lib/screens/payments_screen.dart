import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gym_provider.dart';
import '../models/payment.dart';
import 'package:intl/intl.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  void _loadPayments() {
    context.read<GymProvider>().loadPayments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddPaymentDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<GymProvider>(
        builder: (context, gymProvider, _) {
          if (gymProvider.payments.isEmpty) {
            return const Center(child: Text('No payments found'));
          }
          return ListView.builder(
            itemCount: gymProvider.payments.length,
            itemBuilder: (context, index) {
              final payment = gymProvider.payments[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: const Icon(Icons.attach_money, color: Colors.green),
                  ),
                  title: Text('Rs ${payment.amount.toStringAsFixed(2)}'),
                  subtitle: Text('Member ID: ${payment.memberId} | ${payment.date}'),
                  trailing: Chip(
                    label: Text(payment.status),
                    backgroundColor: payment.status == 'completed'
                        ? Colors.green.withOpacity(0.3)
                        : Colors.orange.withOpacity(0.3),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showAddPaymentDialog() {
    final amountController = TextEditingController();
    final memberIdController = TextEditingController();
    String status = 'completed';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Payment'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: memberIdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Member ID'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount (Rs)'),
            ),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: status,
              items: const [
                DropdownMenuItem(value: 'completed', child: Text('Completed')),
                DropdownMenuItem(value: 'pending', child: Text('Pending')),
              ],
              onChanged: (value) {
                status = value ?? 'completed';
              },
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
              if (memberIdController.text.isNotEmpty &&
                  amountController.text.isNotEmpty) {
                final payment = Payment(
                  id: 0,
                  memberId: int.parse(memberIdController.text),
                  amount: double.parse(amountController.text),
                  date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                  status: status,
                );
                context.read<GymProvider>().addPayment(payment);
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
