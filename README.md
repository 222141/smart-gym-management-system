# 🏋️ Smart Gym Management System

A comprehensive Flutter application for managing gym operations, members, trainers, payments, and fitness tracking.

## ✨ Features

### 🔐 Multi-Role Authentication
- **Admin**: Full system access
- **Trainer**: Member and workout management  
- **Member**: Personal dashboard and progress tracking

### 👥 Member Management
- ✅ Add/Edit/Delete members
- ✅ Track member details (weight, height, status)
- ✅ BMI calculation
- ✅ QR code generation for check-in
- ✅ Status tracking (Active/Inactive)

### 👨‍🏫 Trainer Management
- ✅ Add/Edit/Delete trainers
- ✅ Track specialties
- ✅ Manage trainer-member assignments

### 💳 Membership Plans (NEW)
- ✅ Create and manage membership plans
- ✅ Assign plans to members
- ✅ Track plan validity dates

### 💰 Payment System
- ✅ Record member payments
- ✅ Track payment status (Completed/Pending)
- ✅ View payment history
- ✅ Dashboard revenue tracking

### 💪 Workout Management
- ✅ Assign exercises to members
- ✅ Define sets and repetitions
- ✅ View member workouts

### 📈 Progress Tracking
- ✅ Weight monitoring with historical data
- ✅ BMI tracking and calculation
- ✅ Interactive line charts
- ✅ Add new progress entries

### 💡 Fitness Suggestions (NEW)
- ✅ BMI-based recommendations
- ✅ Personalized workout plans
- ✅ Nutrition and recovery guidance

### 📊 Dashboard Analytics
- ✅ Member statistics
- ✅ Trainer count
- ✅ Revenue overview

---

## 🚀 Quick Start

### Demo Credentials
```
Admin:
  Email: admin@gym.com
  Password: 123456

Trainer:
  Email: trainer@gym.com
  Password: 123456

Member:
  Email: member@gym.com
  Password: 123456
```

### Installation
```bash
flutter pub get
flutter run
```

---

## 💾 Included Mock Data

- **7 Members** (mix of active/inactive)
- **5 Trainers** (diverse specialties)
- **4 Membership Plans** (Basic, Premium, Elite, Yearly)
- **8 Payment Records** (realistic transactions)
- **8 Workout Assignments**
- **9 Progress Entries**

---

## 🛠️ Technologies

- Flutter 3.x
- Provider (State Management)
- SQLite (Local Database)
- fl_chart (Data Visualization)
- qr_flutter (QR Code Generation)

---

## 📚 Documentation

See `PROJECT_DOCUMENTATION.md` for complete details.

---

**Version**: 1.0.0 | Status: Production Ready
