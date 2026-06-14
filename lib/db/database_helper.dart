import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void initSqlite() {
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
}

class DatabaseHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'gym.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT,
            password TEXT,
            role TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE members(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            phone TEXT,
            weight REAL,
            height REAL,
            status TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE trainers(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            specialty TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE payments(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER,
            amount REAL,
            date TEXT,
            status TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE workouts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER,
            exercise TEXT,
            sets INTEGER,
            reps INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE progress(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER,
            weight REAL,
            bmi REAL,
            date TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE plans(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            price REAL,
            duration INTEGER,
            description TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE memberPlans(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER,
            planId INTEGER,
            startDate TEXT,
            endDate TEXT
          )
        ''');

        await seedData(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Migration from version 1 to 2
        if (oldVersion < 2) {
          try {
            // First, ensure trainer and member users exist using INSERT OR IGNORE
            await db.rawInsert('''
              INSERT OR IGNORE INTO users (email, password, role)
              VALUES (?, ?, ?)
            ''', ['trainer@gym.com', '123456', 'trainer']);

            await db.rawInsert('''
              INSERT OR IGNORE INTO users (email, password, role)
              VALUES (?, ?, ?)
            ''', ['member@gym.com', '123456', 'member']);

            // Create plans table if it doesn't exist
            await db.execute('''
              CREATE TABLE IF NOT EXISTS plans(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT,
                price REAL,
                duration INTEGER,
                description TEXT
              )
            ''');

            // Create memberPlans table if it doesn't exist
            await db.execute('''
              CREATE TABLE IF NOT EXISTS memberPlans(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                memberId INTEGER,
                planId INTEGER,
                startDate TEXT,
                endDate TEXT
              )
            ''');

            // Seed the new tables with data
            // Check if plans table is empty before seeding
            final planCount = Sqflite.firstIntValue(
              await db.rawQuery('SELECT COUNT(*) FROM plans'),
            ) ?? 0;

            if (planCount == 0) {
              // Add sample plans
              await db.insert('plans', {
                'name': 'Basic Plan',
                'price': 5000.0,
                'duration': 30,
                'description': 'Access to gym facilities during business hours'
              });

              await db.insert('plans', {
                'name': 'Premium Plan',
                'price': 7500.0,
                'duration': 30,
                'description': 'Unlimited gym access + Personal trainer 1 hour/week'
              });

              await db.insert('plans', {
                'name': 'Elite Plan',
                'price': 12000.0,
                'duration': 30,
                'description': '24/7 access + Personal trainer 3 hours/week + Nutrition consultation'
              });

              await db.insert('plans', {
                'name': 'Yearly Basic',
                'price': 50000.0,
                'duration': 365,
                'description': 'Annual gym membership with 2 months free'
              });

              // Add sample member-plan assignments
              await db.insert('memberPlans', {
                'memberId': 1,
                'planId': 2,
                'startDate': '2026-06-01',
                'endDate': '2026-07-01'
              });

              await db.insert('memberPlans', {
                'memberId': 2,
                'planId': 1,
                'startDate': '2026-06-05',
                'endDate': '2026-07-05'
              });

              await db.insert('memberPlans', {
                'memberId': 3,
                'planId': 3,
                'startDate': '2026-05-01',
                'endDate': '2026-06-01'
              });

              await db.insert('memberPlans', {
                'memberId': 4,
                'planId': 2,
                'startDate': '2026-06-10',
                'endDate': '2026-07-10'
              });

              await db.insert('memberPlans', {
                'memberId': 5,
                'planId': 1,
                'startDate': '2026-06-12',
                'endDate': '2026-07-12'
              });
            }
          } catch (e) {
            // Tables might already exist, continue
            print('Migration error: $e');
          }
        }
      },
    );
  }

  Future<void> seedData(Database db) async {
    // Demo users
    await db.insert('users', {
      'email': 'admin@gym.com',
      'password': '123456',
      'role': 'admin'
    });

    await db.insert('users', {
      'email': 'trainer@gym.com',
      'password': '123456',
      'role': 'trainer'
    });

    await db.insert('users', {
      'email': 'member@gym.com',
      'password': '123456',
      'role': 'member'
    });

    // Sample trainers with different specialties
    await db.insert('trainers', {
      'name': 'John Perera',
      'specialty': 'Body Building'
    });

    await db.insert('trainers', {
      'name': 'Sanjana Kumari',
      'specialty': 'Yoga & Flexibility'
    });

    await db.insert('trainers', {
      'name': 'Arjun Silva',
      'specialty': 'Cardio & Weight Loss'
    });

    await db.insert('trainers', {
      'name': 'Priya Fernando',
      'specialty': 'CrossFit & Strength'
    });

    await db.insert('trainers', {
      'name': 'Rohan Jayasena',
      'specialty': 'Personal Training'
    });

    // Sample members
    await db.insert('members', {
      'name': 'Kasun Silva',
      'phone': '0771234567',
      'weight': 70.0,
      'height': 175.0,
      'status': 'active'
    });

    await db.insert('members', {
      'name': 'Anjali Perera',
      'phone': '0772345678',
      'weight': 65.0,
      'height': 168.0,
      'status': 'active'
    });

    await db.insert('members', {
      'name': 'Chaminda Jayasena',
      'phone': '0773456789',
      'weight': 85.0,
      'height': 180.0,
      'status': 'active'
    });

    await db.insert('members', {
      'name': 'Dilini Wijesuriya',
      'phone': '0774567890',
      'weight': 62.0,
      'height': 165.0,
      'status': 'active'
    });

    await db.insert('members', {
      'name': 'Rajeev Kumar',
      'phone': '0775678901',
      'weight': 78.0,
      'height': 178.0,
      'status': 'active'
    });

    await db.insert('members', {
      'name': 'Shanaya Malik',
      'phone': '0776789012',
      'weight': 68.0,
      'height': 170.0,
      'status': 'inactive'
    });

    await db.insert('members', {
      'name': 'Thilini Dissanayake',
      'phone': '0777890123',
      'weight': 72.0,
      'height': 172.0,
      'status': 'active'
    });

    // Sample payments
    await db.insert('payments', {
      'memberId': 1,
      'amount': 5000.0,
      'date': '2026-06-01',
      'status': 'completed'
    });

    await db.insert('payments', {
      'memberId': 1,
      'amount': 5000.0,
      'date': '2026-05-01',
      'status': 'completed'
    });

    await db.insert('payments', {
      'memberId': 2,
      'amount': 5000.0,
      'date': '2026-06-05',
      'status': 'completed'
    });

    await db.insert('payments', {
      'memberId': 3,
      'amount': 7500.0,
      'date': '2026-06-10',
      'status': 'completed'
    });

    await db.insert('payments', {
      'memberId': 3,
      'amount': 7500.0,
      'date': '2026-05-10',
      'status': 'completed'
    });

    await db.insert('payments', {
      'memberId': 4,
      'amount': 5000.0,
      'date': '2026-05-15',
      'status': 'pending'
    });

    await db.insert('payments', {
      'memberId': 5,
      'amount': 6000.0,
      'date': '2026-06-12',
      'status': 'completed'
    });

    // Sample workouts
    await db.insert('workouts', {
      'memberId': 1,
      'exercise': 'Bench Press',
      'sets': 4,
      'reps': 8
    });

    await db.insert('workouts', {
      'memberId': 1,
      'exercise': 'Squats',
      'sets': 4,
      'reps': 10
    });

    await db.insert('workouts', {
      'memberId': 2,
      'exercise': 'Running',
      'sets': 1,
      'reps': 30
    });

    await db.insert('workouts', {
      'memberId': 2,
      'exercise': 'Yoga',
      'sets': 1,
      'reps': 60
    });

    await db.insert('workouts', {
      'memberId': 3,
      'exercise': 'Deadlift',
      'sets': 4,
      'reps': 6
    });

    await db.insert('workouts', {
      'memberId': 3,
      'exercise': 'Pull-ups',
      'sets': 3,
      'reps': 10
    });

    await db.insert('workouts', {
      'memberId': 4,
      'exercise': 'Yoga Flow',
      'sets': 1,
      'reps': 45
    });

    await db.insert('workouts', {
      'memberId': 5,
      'exercise': 'Cycling',
      'sets': 1,
      'reps': 45
    });

    // Sample progress tracking
    await db.insert('progress', {
      'memberId': 1,
      'weight': 75.0,
      'bmi': 24.5,
      'date': '2026-05-01'
    });

    await db.insert('progress', {
      'memberId': 1,
      'weight': 72.0,
      'bmi': 23.5,
      'date': '2026-06-01'
    });

    await db.insert('progress', {
      'memberId': 2,
      'weight': 67.0,
      'bmi': 23.8,
      'date': '2026-05-15'
    });

    await db.insert('progress', {
      'memberId': 2,
      'weight': 65.0,
      'bmi': 23.1,
      'date': '2026-06-10'
    });

    await db.insert('progress', {
      'memberId': 3,
      'weight': 90.0,
      'bmi': 27.8,
      'date': '2026-05-20'
    });

    await db.insert('progress', {
      'memberId': 3,
      'weight': 85.0,
      'bmi': 26.3,
      'date': '2026-06-12'
    });

    await db.insert('progress', {
      'memberId': 4,
      'weight': 62.0,
      'bmi': 22.7,
      'date': '2026-06-01'
    });

    await db.insert('progress', {
      'memberId': 5,
      'weight': 80.0,
      'bmi': 25.2,
      'date': '2026-05-25'
    });

    await db.insert('progress', {
      'memberId': 5,
      'weight': 78.0,
      'bmi': 24.7,
      'date': '2026-06-12'
    });

    // Sample membership plans
    await db.insert('plans', {
      'name': 'Basic Plan',
      'price': 5000.0,
      'duration': 30,
      'description': 'Access to gym facilities during business hours'
    });

    await db.insert('plans', {
      'name': 'Premium Plan',
      'price': 7500.0,
      'duration': 30,
      'description': 'Unlimited gym access + Personal trainer 1 hour/week'
    });

    await db.insert('plans', {
      'name': 'Elite Plan',
      'price': 12000.0,
      'duration': 30,
      'description': '24/7 access + Personal trainer 3 hours/week + Nutrition consultation'
    });

    await db.insert('plans', {
      'name': 'Yearly Basic',
      'price': 50000.0,
      'duration': 365,
      'description': 'Annual gym membership with 2 months free'
    });

    // Member plan assignments
    await db.insert('memberPlans', {
      'memberId': 1,
      'planId': 2,
      'startDate': '2026-06-01',
      'endDate': '2026-07-01'
    });

    await db.insert('memberPlans', {
      'memberId': 2,
      'planId': 1,
      'startDate': '2026-06-05',
      'endDate': '2026-07-05'
    });

    await db.insert('memberPlans', {
      'memberId': 3,
      'planId': 3,
      'startDate': '2026-05-01',
      'endDate': '2026-06-01'
    });

    await db.insert('memberPlans', {
      'memberId': 4,
      'planId': 2,
      'startDate': '2026-06-10',
      'endDate': '2026-07-10'
    });

    await db.insert('memberPlans', {
      'memberId': 5,
      'planId': 1,
      'startDate': '2026-06-12',
      'endDate': '2026-07-12'
    });
  }

  Future<Map?> loginUser(String email, String password) async {
    final database = await db;
    final result = await database.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> addMember(Map<String, dynamic> member) async {
    final database = await db;
    return await database.insert('members', member);
  }

  Future<List<Map>> getMembers() async {
    final database = await db;
    return await database.query('members');
  }

  Future<Map?> getMember(int id) async {
    final database = await db;
    final result = await database.query('members', where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateMember(int id, Map<String, dynamic> member) async {
    final database = await db;
    return await database.update('members', member, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteMember(int id) async {
    final database = await db;
    return await database.delete('members', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> addTrainer(Map<String, dynamic> trainer) async {
    final database = await db;
    return await database.insert('trainers', trainer);
  }

  Future<List<Map>> getTrainers() async {
    final database = await db;
    return await database.query('trainers');
  }

  Future<int> updateTrainer(int id, Map<String, dynamic> trainer) async {
    final database = await db;
    return await database.update('trainers', trainer, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteTrainer(int id) async {
    final database = await db;
    return await database.delete('trainers', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> addPayment(Map<String, dynamic> payment) async {
    final database = await db;
    return await database.insert('payments', payment);
  }

  Future<List<Map>> getPayments({int? memberId}) async {
    final database = await db;
    if (memberId != null) {
      return await database.query('payments', where: 'memberId = ?', whereArgs: [memberId]);
    }
    return await database.query('payments');
  }

  Future<int> addWorkout(Map<String, dynamic> workout) async {
    final database = await db;
    return await database.insert('workouts', workout);
  }

  Future<List<Map>> getWorkouts({int? memberId}) async {
    final database = await db;
    if (memberId != null) {
      return await database.query('workouts', where: 'memberId = ?', whereArgs: [memberId]);
    }
    return await database.query('workouts');
  }

  Future<int> addProgress(Map<String, dynamic> progress) async {
    final database = await db;
    return await database.insert('progress', progress);
  }

  Future<List<Map>> getProgress(int memberId) async {
    final database = await db;
    return await database.query('progress', where: 'memberId = ?', whereArgs: [memberId]);
  }

  Future<int> getActiveMembersCount() async {
    final database = await db;
    final result = await database.rawQuery('SELECT COUNT(*) as count FROM members WHERE status = "active"');
    return result.isNotEmpty ? result.first['count'] as int : 0;
  }

  Future<int> getTotalMembersCount() async {
    final database = await db;
    final result = await database.rawQuery('SELECT COUNT(*) as count FROM members');
    return result.isNotEmpty ? result.first['count'] as int : 0;
  }

  Future<int> getTrainersCount() async {
    final database = await db;
    final result = await database.rawQuery('SELECT COUNT(*) as count FROM trainers');
    return result.isNotEmpty ? result.first['count'] as int : 0;
  }

  Future<double> getTotalPayments() async {
    final database = await db;
    final result = await database.rawQuery('SELECT SUM(amount) as total FROM payments WHERE status = "completed"');
    if (result.isNotEmpty && result.first['total'] != null) {
      return (result.first['total'] as num).toDouble();
    }
    return 0.0;
  }

  Future<int> addPlan(Map<String, dynamic> plan) async {
    final database = await db;
    return await database.insert('plans', plan);
  }

  Future<List<Map>> getPlans() async {
    final database = await db;
    return await database.query('plans');
  }

  Future<Map?> getPlan(int id) async {
    final database = await db;
    final result = await database.query('plans', where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updatePlan(int id, Map<String, dynamic> plan) async {
    final database = await db;
    return await database.update('plans', plan, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deletePlan(int id) async {
    final database = await db;
    return await database.delete('plans', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> assignPlanToMember(int memberId, int planId, String startDate, String endDate) async {
    final database = await db;
    return await database.insert('memberPlans', {
      'memberId': memberId,
      'planId': planId,
      'startDate': startDate,
      'endDate': endDate,
    });
  }

  Future<List<Map>> getMemberPlans(int memberId) async {
    final database = await db;
    return await database.query('memberPlans', where: 'memberId = ?', whereArgs: [memberId]);
  }

  Future<List<Map>> getPlanWithMembers(int planId) async {
    final database = await db;
    return await database.rawQuery('''
      SELECT m.*, mp.startDate, mp.endDate FROM memberPlans mp
      JOIN members m ON mp.memberId = m.id
      WHERE mp.planId = ?
    ''', [planId]);
  }
}
