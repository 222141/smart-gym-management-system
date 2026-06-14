import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/member.dart';
import '../models/trainer.dart';
import '../models/payment.dart';
import '../models/workout.dart';
import '../models/progress.dart';
import '../models/plan.dart';

class GymProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Member> _members = [];
  List<Trainer> _trainers = [];
  List<Payment> _payments = [];
  List<Workout> _workouts = [];
  List<Plan> _plans = [];

  int _totalMembers = 0;
  int _activeMembers = 0;
  int _trainersCount = 0;
  double _totalPayments = 0.0;

  List<Member> get members => _members;
  List<Trainer> get trainers => _trainers;
  List<Payment> get payments => _payments;
  List<Workout> get workouts => _workouts;
  List<Plan> get plans => _plans;

  int get totalMembers => _totalMembers;
  int get activeMembers => _activeMembers;
  int get trainersCount => _trainersCount;
  double get totalPayments => _totalPayments;

  Future<void> loadDashboardData() async {
    _totalMembers = await _dbHelper.getTotalMembersCount();
    _activeMembers = await _dbHelper.getActiveMembersCount();
    _trainersCount = await _dbHelper.getTrainersCount();
    _totalPayments = await _dbHelper.getTotalPayments();
    notifyListeners();
  }

  Future<void> loadMembers() async {
    final result = await _dbHelper.getMembers();
    _members = result.map((m) => Member.fromMap(m)).toList();
    notifyListeners();
  }

  Future<void> addMember(Member member) async {
    final memberMap = member.toMap();
    memberMap.remove('id');
    await _dbHelper.addMember(memberMap);
    await loadMembers();
  }

  Future<void> updateMember(Member member) async {
    await _dbHelper.updateMember(member.id, member.toMap());
    await loadMembers();
  }

  Future<void> deleteMember(int id) async {
    await _dbHelper.deleteMember(id);
    await loadMembers();
  }

  Future<void> loadTrainers() async {
    final result = await _dbHelper.getTrainers();
    _trainers = result.map((t) => Trainer.fromMap(t)).toList();
    notifyListeners();
  }

  Future<void> addTrainer(Trainer trainer) async {
    final trainerMap = trainer.toMap();
    trainerMap.remove('id');
    await _dbHelper.addTrainer(trainerMap);
    await loadTrainers();
  }

  Future<void> updateTrainer(Trainer trainer) async {
    await _dbHelper.updateTrainer(trainer.id, trainer.toMap());
    await loadTrainers();
  }

  Future<void> deleteTrainer(int id) async {
    await _dbHelper.deleteTrainer(id);
    await loadTrainers();
  }

  Future<void> loadPayments({int? memberId}) async {
    final result = await _dbHelper.getPayments(memberId: memberId);
    _payments = result.map((p) => Payment.fromMap(p)).toList();
    notifyListeners();
  }

  Future<void> addPayment(Payment payment) async {
    final paymentMap = payment.toMap();
    paymentMap.remove('id');
    await _dbHelper.addPayment(paymentMap);
    await loadDashboardData();
    await loadPayments();
  }

  Future<void> loadWorkouts({int? memberId}) async {
    final result = await _dbHelper.getWorkouts(memberId: memberId);
    _workouts = result.map((w) => Workout.fromMap(w)).toList();
    notifyListeners();
  }

  Future<void> addWorkout(Workout workout) async {
    final workoutMap = workout.toMap();
    workoutMap.remove('id');
    await _dbHelper.addWorkout(workoutMap);
    await loadWorkouts();
  }

  Future<List<Progress>> loadProgress(int memberId) async {
    final result = await _dbHelper.getProgress(memberId);
    return result.map((p) => Progress.fromMap(p)).toList();
  }

  Future<void> addProgress(Progress progress) async {
    final progressMap = progress.toMap();
    progressMap.remove('id');
    await _dbHelper.addProgress(progressMap);
  }

  Future<void> loadPlans() async {
    final result = await _dbHelper.getPlans();
    _plans = result.map((p) => Plan.fromMap(p)).toList();
    notifyListeners();
  }

  Future<void> addPlan(Plan plan) async {
    final planMap = plan.toMap();
    planMap.remove('id');
    await _dbHelper.addPlan(planMap);
    await loadPlans();
  }

  Future<void> updatePlan(Plan plan) async {
    await _dbHelper.updatePlan(plan.id, plan.toMap());
    await loadPlans();
  }

  Future<void> deletePlan(int id) async {
    await _dbHelper.deletePlan(id);
    await loadPlans();
  }

  Future<void> assignPlanToMember(int memberId, int planId, String startDate, String endDate) async {
    await _dbHelper.assignPlanToMember(memberId, planId, startDate, endDate);
  }

  Future<List<Map>> getMemberPlans(int memberId) async {
    return await _dbHelper.getMemberPlans(memberId);
  }
}
