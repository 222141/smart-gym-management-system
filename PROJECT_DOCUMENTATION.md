# Smart Gym Management System - Complete Documentation

## 📋 Project Overview

Smart Gym Management System is a comprehensive Flutter application designed to streamline gym operations, member management, trainer coordination, and fitness tracking. Built with modern architecture patterns using Provider for state management and SQLite for local data persistence.

---

## 🎯 Key Features

### 1. **Authentication System**
- Multi-role login system (Admin, Trainer, Member)
- Secure credential validation
- Role-based dashboard routing
- Demo credentials for testing:
  - **Admin**: `admin@gym.com` / `123456`
  - **Trainer**: `trainer@gym.com` / `123456`
  - **Member**: `member@gym.com` / `123456`

### 2. **Member Management** (Admin)
- Add new members with details (name, phone, weight, height)
- View all members with comprehensive information
- Edit member details
- Delete members
- View member BMI and health status
- QR code generation for check-in systems
- Status tracking (Active/Inactive)

### 3. **Trainer Management** (Admin)
- Add trainers with specialties:
  - Body Building
  - Yoga & Flexibility
  - Cardio & Weight Loss
  - CrossFit & Strength
  - Personal Training
- Edit trainer information
- Delete trainers
- View trainer list with specialties

### 4. **Membership Plans** (NEW)
- Create and manage multiple membership plans
- Plans include:
  - Basic Plan: Rs 5000/month (gym access during business hours)
  - Premium Plan: Rs 7500/month (unlimited access + 1 hr trainer/week)
  - Elite Plan: Rs 12000/month (24/7 access + 3 hrs trainer/week + nutrition)
  - Yearly Plans with discounts
- Assign plans to members
- Track plan validity dates
- Edit and delete plans

### 5. **Payment Tracking** (Admin)
- Record member payments
- Track payment status (Completed/Pending)
- Payment history with dates and amounts
- Dashboard showing total completed payments
- Filter payments by status
- Currency: Sri Lankan Rupees (Rs)

### 6. **Workout Management** (Admin & Trainer)
- Assign exercises to members
- Define sets and repetitions
- Track workout assignments
- View member workouts by member
- Exercises include:
  - Strength training (Bench Press, Squats, Deadlifts)
  - Cardio (Running, Cycling)
  - Flexibility (Yoga, Stretching)
  - And more custom exercises

### 7. **Progress Tracking** (Member & Admin)
- Weight tracking with historical data
- BMI calculation and monitoring
- Interactive line charts showing:
  - Weight progression over time
  - BMI progression
- Add new progress entries
- View detailed progress history
- Visual trends with fl_chart library

### 8. **Fitness Suggestions** (Member)
- Personalized workout recommendations based on BMI
- Categories:
  - **Underweight (BMI < 18.5)**: Focus on strength training
  - **Healthy Weight (BMI 18.5-24.9)**: Maintain current fitness
  - **Overweight (BMI 25-29.9)**: Increase cardio and diet control
  - **Obese (BMI ≥ 30)**: Consult trainer, intensive program
- Comprehensive wellness tips
- Recovery and nutrition guidance
- Training frequency recommendations

### 9. **QR Code System** (Member Check-in)
- Generate unique QR codes for members
- Display member information on QR
- Share/export QR codes
- Use for automated attendance/check-in

### 10. **Admin Dashboard**
- Overview of key metrics:
  - Total members count
  - Active members count
  - Total trainers count
  - Total completed payments
- Quick navigation to all management features
- Centralized control hub

### 11. **Trainer Dashboard**
- View total members
- Access member management
- Manage workout assignments
- Track member progress

### 12. **Member Dashboard**
- Personal fitness profile
- Current weight, height, and BMI display
- Status overview
- Access to:
  - Fitness suggestions
  - Personal workouts
  - Progress tracking
- Member-specific data visualization

---

## 📱 App Structure

### Models (`lib/models/`)
```
├── user.dart              # User authentication model
├── member.dart            # Member data model
├── trainer.dart           # Trainer data model
├── payment.dart           # Payment records
├── workout.dart           # Workout assignments
├── progress.dart          # Weight & BMI tracking
├── plan.dart              # Membership plans (NEW)
└── fitness_suggestion.dart # AI suggestions (NEW)
```

### Screens (`lib/screens/`)
```
├── login_screen.dart              # Authentication
├── admin_dashboard.dart           # Admin main hub
├── member_management.dart         # Member CRUD
├── trainer_management.dart        # Trainer CRUD
├── payments_screen.dart           # Payment tracking
├── membership_plans_screen.dart   # Plan management (NEW)
├── workouts_screen.dart           # Workout assignments
├── trainer_dashboard.dart         # Trainer view
├── member_dashboard.dart          # Member home (ENHANCED)
├── progress_tracking.dart         # Charts & history
├── fitness_suggestion_screen.dart # Recommendations (NEW)
├── my_workouts_screen.dart        # Member workouts (NEW)
└── qr_code_screen.dart            # QR generation
```

### Providers (`lib/providers/`)
```
├── auth_provider.dart  # Authentication state
└── gym_provider.dart   # Gym data management
```

### Database (`lib/db/`)
```
└── database_helper.dart # SQLite operations & schema
```

---

## 💾 Database Schema

### Users Table
```sql
CREATE TABLE users(
  id INTEGER PRIMARY KEY,
  email TEXT,
  password TEXT,
  role TEXT  -- 'admin', 'trainer', 'member'
)
```

### Members Table
```sql
CREATE TABLE members(
  id INTEGER PRIMARY KEY,
  name TEXT,
  phone TEXT,
  weight REAL,
  height REAL,
  status TEXT  -- 'active', 'inactive'
)
```

### Trainers Table
```sql
CREATE TABLE trainers(
  id INTEGER PRIMARY KEY,
  name TEXT,
  specialty TEXT
)
```

### Plans Table (NEW)
```sql
CREATE TABLE plans(
  id INTEGER PRIMARY KEY,
  name TEXT,
  price REAL,
  duration INTEGER,  -- in days
  description TEXT
)
```

### Member Plans Table (NEW)
```sql
CREATE TABLE memberPlans(
  id INTEGER PRIMARY KEY,
  memberId INTEGER,
  planId INTEGER,
  startDate TEXT,
  endDate TEXT
)
```

### Payments Table
```sql
CREATE TABLE payments(
  id INTEGER PRIMARY KEY,
  memberId INTEGER,
  amount REAL,
  date TEXT,
  status TEXT  -- 'completed', 'pending'
)
```

### Workouts Table
```sql
CREATE TABLE workouts(
  id INTEGER PRIMARY KEY,
  memberId INTEGER,
  exercise TEXT,
  sets INTEGER,
  reps INTEGER
)
```

### Progress Table
```sql
CREATE TABLE progress(
  id INTEGER PRIMARY KEY,
  memberId INTEGER,
  weight REAL,
  bmi REAL,
  date TEXT
)
```

---

## 📊 Mock Data Included

The system comes pre-populated with realistic demo data:

### Members (7 total)
- Kasun Silva (Active, Body Building focus)
- Anjali Perera (Active, Weight Loss)
- Chaminda Jayasena (Active, Strength)
- Dilini Wijesuriya (Active, Yoga)
- Rajeev Kumar (Active, Cardio)
- Shanaya Malik (Inactive)
- Thilini Dissanayake (Active)

### Trainers (5 total)
- John Perera (Body Building)
- Sanjana Kumari (Yoga & Flexibility)
- Arjun Silva (Cardio & Weight Loss)
- Priya Fernando (CrossFit & Strength)
- Rohan Jayasena (Personal Training)

### Membership Plans (4 total)
- Basic Plan: Rs 5000/30 days
- Premium Plan: Rs 7500/30 days
- Elite Plan: Rs 12000/30 days
- Yearly Basic: Rs 50000/365 days

### Sample Data
- 8 Payment records (mix of completed/pending)
- 8 Workout assignments
- 9 Progress tracking entries
- Member-plan relationships

---

## 🚀 Key Technologies

### Dependencies
```yaml
flutter:
  sdk: flutter

provider: ^6.0.0              # State management
sqflite: ^2.2.0               # SQLite local database
sqflite_common_ffi_web: ^1.0  # Web support
path: ^1.8.0                  # Path utilities
path_provider: ^2.0.0         # File system access
fl_chart: ^0.55.0             # Charts & graphs
qr_flutter: ^4.0.0            # QR code generation
intl: ^0.19.0                 # Date formatting
```

---

## 🎨 UI/UX Features

- **Material Design 3**: Modern, clean interface
- **Responsive Layout**: Works on phones, tablets, and web
- **Color-coded Cards**: Easy visual identification
- **Interactive Charts**: Real-time fitness tracking visualization
- **Smooth Navigation**: Intuitive app flow
- **Status Indicators**: Color-coded status chips
- **Icons**: Consistent use of Material icons

---

## 🔐 Security Considerations

- Local SQLite database (no server transmission)
- Role-based access control
- Simple authentication for demo
- Sensitive data only stored locally
- Can be enhanced with:
  - Password hashing
  - Encrypted local storage
  - JWT tokens
  - Server-side authentication

---

## 📈 Fitness Suggestion Algorithm

The system uses BMI-based recommendations:

```
BMI = Weight(kg) / (Height(m))²

< 18.5:      Underweight    → Strength focus
18.5 - 24.9: Healthy        → Maintain fitness
25.0 - 29.9: Overweight     → Cardio focus
≥ 30:        Obese          → Comprehensive program
```

Each category provides:
- Specific training recommendations
- Frequency guidelines
- Nutrition advice
- Recovery tips
- Important warnings

---

## 🔄 User Workflows

### Admin Workflow
1. Login → Admin Dashboard
2. View stats (members, trainers, payments)
3. Manage members (add/edit/delete)
4. Manage trainers
5. Create membership plans
6. Track payments
7. Assign workouts
8. Monitor progress

### Trainer Workflow
1. Login → Trainer Dashboard
2. View all members
3. Manage workouts
4. Assign/edit exercises
5. Track member progress
6. Monitor performance

### Member Workflow
1. Login → Member Dashboard
2. View personal profile
3. Get fitness suggestions
4. View assigned workouts
5. Track progress
6. View charts

---

## 🛠️ Development & Customization

### Adding a New Feature
1. Create model in `lib/models/`
2. Add database schema in `database_helper.dart`
3. Add provider methods in `gym_provider.dart`
4. Create screen in `lib/screens/`
5. Add navigation in relevant dashboard

### Database Modifications
- Edit `onCreate` method in `database_helper.dart`
- Update version number
- Add migration if needed

---

## 📝 Notes for Users

### Demo Accounts
- All accounts have password `123456`
- Admin has full system access
- Trainer can manage workouts
- Member sees only personal data

### First Time Setup
1. Launch app
2. Choose any demo account to login
3. Explore features using existing mock data
4. Add new data as needed

### Best Practices
- Regularly update member progress
- Keep trainer specialties accurate
- Monitor payment status
- Review fitness suggestions with members
- Use QR codes for check-in

---

## 🐛 Testing Scenarios

### Member Management
- [ ] Add member with valid data
- [ ] Edit member status
- [ ] Delete member
- [ ] View QR code
- [ ] Check BMI calculation

### Trainer Management
- [ ] Add trainer with specialty
- [ ] Edit trainer information
- [ ] Delete trainer

### Payments
- [ ] Record payment
- [ ] Filter by status
- [ ] View total revenue

### Workouts
- [ ] Assign workout to member
- [ ] View member's workouts
- [ ] Check sets/reps

### Progress
- [ ] Add weight entry
- [ ] View chart progression
- [ ] Check BMI history

### Fitness Suggestions
- [ ] View for different BMI ranges
- [ ] Check personalized recommendations

---

## 🚀 Future Enhancements

1. **Backend Integration**: Connect to REST API
2. **Advanced Analytics**: More detailed reports
3. **SMS Notifications**: Payment & renewal reminders
4. **Attendance System**: QR code scanning
5. **Social Features**: Member challenges
6. **Video Workouts**: Integration with video library
7. **Nutrition Plans**: Meal planning system
8. **Subscription Management**: Auto-renewal
9. **Mobile App Extensions**: iOS native features
10. **Cloud Sync**: Real-time data synchronization

---

## 📞 Support & Troubleshooting

### Common Issues

**Database not initializing:**
- Clear app data
- Reinstall app
- Check storage permissions

**Charts not displaying:**
- Ensure progress data exists
- Check date format (YYYY-MM-DD)

**Login fails:**
- Verify credentials match demo accounts
- Clear app cache

---

## 📄 License

This project is created for educational purposes.

---

**Version**: 1.0.0  
**Last Updated**: June 2026  
**Developer**: Smart Gym Team  
**Status**: Production Ready
