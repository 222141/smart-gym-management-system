# Screen Navigation Guide - Smart Gym Management System

## Login Screen
**Path**: `lib/screens/login_screen.dart`
**Access**: App startup
**Credentials**: 
- Admin: admin@gym.com / 123456
- Trainer: trainer@gym.com / 123456
- Member: member@gym.com / 123456

---

## Admin Dashboard
**Path**: `lib/screens/admin_dashboard.dart`
**Access**: Admin login
**Features**: 
- Dashboard metrics (Members, Trainers, Payments)
- Navigation menu to all management screens

### Menu Items:
1. **Member Management** → member_management.dart
2. **Trainer Management** → trainer_management.dart
3. **Workouts** → workouts_management_screen.dart (NEW)
4. **Payments** → payments_screen.dart
5. **Manage Plans** → membership_plans_screen.dart (NEW)
6. **Assign Plans to Members** → member_plan_assignment_screen.dart (NEW)

---

## Member Management
**Path**: `lib/screens/member_management.dart`
**Access**: Admin Dashboard → Member Management
**Features**:
- Add new members
- Edit member details
- Delete members
- View member info
- Generate QR codes
- Filter by status

**Actions**:
- [+] button: Add member
- Click member: View details
- Menu: Edit, QR Code, Delete

---

## Trainer Management
**Path**: `lib/screens/trainer_management.dart`
**Access**: Admin Dashboard → Trainer Management
**Features**:
- Add trainers
- Edit trainer info
- Delete trainers
- View specialties

---

## Workouts Management
**Path**: `lib/screens/workouts_management_screen.dart` (NEW)
**Access**: 
- Admin Dashboard → Workouts
- Trainer Dashboard → Manage Workouts
**Features**:
- Filter workouts by member
- Color-coded exercises (🏋️ 🧘 🏃 etc)
- Visual sets/reps badges
- Add new workouts
- Member-specific view

---

## Membership Plans Screen
**Path**: `lib/screens/membership_plans_screen.dart` (NEW)
**Access**: Admin Dashboard → Manage Plans
**Features**:
- Create new plans
- Edit plan details
- Delete plans
- View plan information
- Plan pricing and duration

**Plans Available**:
- Basic Plan: Rs 5000/30 days
- Premium Plan: Rs 7500/30 days
- Elite Plan: Rs 12000/30 days
- Yearly Basic: Rs 50000/365 days

---

## Member Plan Assignment
**Path**: `lib/screens/member_plan_assignment_screen.dart` (NEW)
**Access**: Admin Dashboard → Assign Plans to Members
**Features**:
- View all members
- See assigned plans per member
- Assign new plans to members
- Set plan start/end dates
- Manage member subscriptions

---

## Payments Screen
**Path**: `lib/screens/payments_screen.dart`
**Access**: Admin Dashboard → Payments
**Features**:
- Record payments
- Filter by status
- View payment history
- Add payment records
- Track revenue

---

## Trainer Dashboard
**Path**: `lib/screens/trainer_dashboard.dart`
**Access**: Trainer login
**Features**:
- View member count
- Access member list
- Manage workouts

### Menu Items:
1. **View Members** → member_management.dart
2. **Manage Workouts** → workouts_management_screen.dart

---

## Member Dashboard
**Path**: `lib/screens/member_dashboard.dart`
**Access**: Member login
**Features**:
- View personal profile
- Display weight, height, BMI
- Membership status
- Quick action buttons

### Action Buttons:
1. **Get Fitness Suggestion** → fitness_suggestion_screen.dart
2. **My Workouts** → my_workouts_screen.dart
3. **Track My Progress** → progress_tracking.dart

---

## My Workouts Screen
**Path**: `lib/screens/my_workouts_screen.dart` (NEW)
**Access**: Member Dashboard → My Workouts
**Features**:
- View assigned workouts
- Color-coded exercises
- Sets and reps display
- Exercise-specific emojis
- Member-only view

---

## Progress Tracking Screen
**Path**: `lib/screens/progress_tracking.dart`
**Access**: Member Dashboard → Track My Progress
**Features**:
- View weight progress chart
- View BMI progress chart
- Add new weight entry
- See progress history
- Track fitness improvements

---

## Fitness Suggestion Screen
**Path**: `lib/screens/fitness_suggestion_screen.dart` (NEW)
**Access**: Member Dashboard → Get Fitness Suggestion
**Features**:
- BMI-based recommendations
- Personalized training plan
- Strength training tips
- Cardio guidance
- Nutrition advice
- Recovery tips
- Color-coded categories

**BMI Categories**:
- Underweight (< 18.5): Strength focus
- Healthy (18.5-24.9): Maintain fitness
- Overweight (25-29.9): Cardio focus
- Obese (≥ 30): Comprehensive program

---

## QR Code Screen
**Path**: `lib/screens/qr_code_screen.dart`
**Access**: Admin → Member Management → Member → QR Code
**Features**:
- Generate QR code
- Display member name and ID
- Share QR code
- Member check-in system

---

## Navigation Flow Diagram

```
LOGIN
├── Admin Login
│   └── ADMIN DASHBOARD
│       ├── Member Management
│       │   ├── Add Member
│       │   ├── Edit Member
│       │   ├── View QR Code
│       │   └── Delete Member
│       ├── Trainer Management
│       │   ├── Add Trainer
│       │   ├── Edit Trainer
│       │   └── Delete Trainer
│       ├── Workouts
│       │   ├── Filter by Member
│       │   └── Add Workout
│       ├── Payments
│       │   └── Add Payment
│       ├── Manage Plans
│       │   ├── Add Plan
│       │   ├── Edit Plan
│       │   └── Delete Plan
│       └── Assign Plans to Members
│           └── Assign to Member
│
├── Trainer Login
│   └── TRAINER DASHBOARD
│       ├── View Members
│       └── Manage Workouts
│
└── Member Login
    └── MEMBER DASHBOARD
        ├── Get Fitness Suggestion
        ├── My Workouts
        └── Track My Progress
            ├── Add Progress
            └── View Charts
```

---

## Screen Summary Table

| Screen | Path | Role | Features |
|--------|------|------|----------|
| Login | login_screen.dart | All | Multi-role auth |
| Admin Dashboard | admin_dashboard.dart | Admin | Hub & navigation |
| Member Mgmt | member_management.dart | Admin | CRUD members |
| Trainer Mgmt | trainer_management.dart | Admin | CRUD trainers |
| Workouts | workouts_management_screen.dart | Admin/Trainer | CRUD workouts |
| Plans | membership_plans_screen.dart | Admin | CRUD plans |
| Assign Plans | member_plan_assignment_screen.dart | Admin | Assign plans |
| Payments | payments_screen.dart | Admin | CRUD payments |
| Trainer Dashboard | trainer_dashboard.dart | Trainer | Hub |
| Member Dashboard | member_dashboard.dart | Member | Profile |
| My Workouts | my_workouts_screen.dart | Member | View workouts |
| Progress | progress_tracking.dart | Member | Charts & history |
| Fitness Tips | fitness_suggestion_screen.dart | Member | Recommendations |
| QR Code | qr_code_screen.dart | Admin/Member | Generate QR |

---

## Total Screens: 13

- Admin Screens: 8
- Trainer Screens: 2
- Member Screens: 4
- Shared Screens: 1 (Login)

---

**Version**: 1.0.1
**Last Updated**: June 2026
**Status**: Complete & Tested
