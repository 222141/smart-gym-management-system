import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/gym_provider.dart';
import '../models/progress.dart';
import 'package:intl/intl.dart';

class ProgressTracking extends StatefulWidget {
  final int memberId;

  const ProgressTracking({super.key, required this.memberId});

  @override
  State<ProgressTracking> createState() => _ProgressTrackingState();
}

class _ProgressTrackingState extends State<ProgressTracking> {
  late Future<List<Progress>> _progressFuture;

  @override
  void initState() {
    super.initState();
    _progressFuture =
        context.read<GymProvider>().loadProgress(widget.memberId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress Tracking'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddProgressDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Progress>>(
        future: _progressFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No progress data found'));
          }

          final progressList = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Center(
                  child: Text(
                    'Weight Progress',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                if (progressList.isNotEmpty)
                  SizedBox(
                    height: 300,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                if (value.toInt() < progressList.length) {
                                  return Text(
                                    progressList[value.toInt()]
                                        .date
                                        .substring(5),
                                    style: const TextStyle(fontSize: 10),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  '${value.toInt()} kg',
                                  style: const TextStyle(fontSize: 10),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: true),
                        minX: 0,
                        maxX: (progressList.length - 1).toDouble(),
                        minY: (progressList
                                .map((p) => p.weight)
                                .reduce((a, b) => a < b ? a : b) -
                            10),
                        maxY: (progressList
                                .map((p) => p.weight)
                                .reduce((a, b) => a > b ? a : b) +
                            10),
                        lineBarsData: [
                          LineChartBarData(
                            spots: List.generate(
                              progressList.length,
                              (index) => FlSpot(
                                index.toDouble(),
                                progressList[index].weight,
                              ),
                            ),
                            isCurved: true,
                            color: Colors.blue,
                            barWidth: 2,
                            dotData: const FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'BMI Progress',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                if (progressList.isNotEmpty)
                  SizedBox(
                    height: 300,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: true),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                if (value.toInt() < progressList.length) {
                                  return Text(
                                    progressList[value.toInt()]
                                        .date
                                        .substring(5),
                                    style: const TextStyle(fontSize: 10),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toStringAsFixed(1),
                                  style: const TextStyle(fontSize: 10),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: true),
                        minX: 0,
                        maxX: (progressList.length - 1).toDouble(),
                        minY: (progressList
                                .map((p) => p.bmi)
                                .reduce((a, b) => a < b ? a : b) -
                            2),
                        maxY: (progressList
                                .map((p) => p.bmi)
                                .reduce((a, b) => a > b ? a : b) +
                            2),
                        lineBarsData: [
                          LineChartBarData(
                            spots: List.generate(
                              progressList.length,
                              (index) => FlSpot(
                                index.toDouble(),
                                progressList[index].bmi,
                              ),
                            ),
                            isCurved: true,
                            color: Colors.green,
                            barWidth: 2,
                            dotData: const FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'History',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: progressList.length,
                  itemBuilder: (context, index) {
                    final progress = progressList[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text('${progress.weight} kg | BMI: ${progress.bmi.toStringAsFixed(2)}'),
                        subtitle: Text(progress.date),
                      ),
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

  void _showAddProgressDialog() {
    final weightController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Progress'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Weight (kg)'),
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
              if (weightController.text.isNotEmpty) {
                final weight = double.parse(weightController.text);
                final bmi = weight / ((175 / 100) * (175 / 100));
                final progress = Progress(
                  id: 0,
                  memberId: widget.memberId,
                  weight: weight,
                  bmi: bmi,
                  date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                );
                context.read<GymProvider>().addProgress(progress);
                Navigator.pop(context);
                setState(() {
                  _progressFuture =
                      context.read<GymProvider>().loadProgress(widget.memberId);
                });
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
