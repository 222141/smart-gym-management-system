# Login Troubleshooting Guide

## Problem
Cannot login with trainer or member accounts:
- trainer@gym.com / 123456 ❌
- member@gym.com / 123456 ❌

## Solutions (Try in Order)

### Solution 1: Delete Old Database (MOST EFFECTIVE)

The issue is usually that an old database exists without the trainer/member user accounts.

#### For Windows:
```bash
# Navigate to app data folder
cd %APPDATA%

# Delete the app database
rmdir /s smart_gym

# Or manually: Open C:\Users\YOUR_USERNAME\AppData\Roaming
# Delete any smart_gym or gym.db files
```

#### For macOS:
```bash
rm -rf ~/Library/Application\ Support/smart_gym
rm -rf ~/Library/Caches/smart_gym
```

#### For Linux:
```bash
rm -rf ~/.config/smart_gym
rm -rf ~/.local/share/smart_gym
```

#### For Android Emulator/Device:
```bash
flutter clean
adb uninstall com.example.smart_gym
flutter run
```

#### For iOS:
```bash
flutter clean
flutter run
```

---

### Solution 2: Full Clean Build

```bash
# Step 1: Clean everything
flutter clean

# Step 2: Delete pubspec.lock
rm pubspec.lock

# Step 3: Get fresh dependencies
flutter pub get

# Step 4: Run fresh
flutter run
```

This forces a complete rebuild and new database creation.

---

### Solution 3: Database Reset Script

If you want to keep the app but reset database:

**Android/iOS:**
1. Open Settings → Apps → Smart Gym
2. Storage → Clear Data
3. Run the app again

**Web/Desktop:**
1. Delete the database file
2. Restart the app

---

## Verification Steps

After applying any solution:

### Step 1: Test Admin Login
```
Email: admin@gym.com
Password: 123456
Expected: Admin Dashboard loads ✅
```

### Step 2: Test Trainer Login
```
Email: trainer@gym.com
Password: 123456
Expected: Trainer Dashboard loads ✅
```

### Step 3: Test Member Login
```
Email: member@gym.com
Password: 123456
Expected: Member Dashboard loads ✅
```

---

## Expected Behavior

### Admin Dashboard
- Shows stats (Members, Trainers, Payments)
- Menu with 6 options:
  1. Member Management
  2. Trainer Management
  3. Workouts
  4. Payments
  5. Manage Plans
  6. Assign Plans to Members

### Trainer Dashboard
- Shows member count
- Menu with 2 options:
  1. View Members
  2. Manage Workouts

### Member Dashboard
- Shows personal profile
- Shows weight, height, BMI
- Menu with 3 buttons:
  1. Get Fitness Suggestion
  2. My Workouts
  3. Track My Progress

---

## If Still Not Working

### Check Flutter Installation
```bash
flutter doctor
```

### Check Database
```bash
# View database (requires sqlite3)
sqlite3 ~/.local/share/smart_gym/gym.db
SELECT * FROM users;
```

### Check Logs
```bash
# Run with verbose logging
flutter run -v
```

### Reset Everything
```bash
# Complete reset
flutter clean
rm -rf pubspec.lock
flutter pub get
flutter pub cache clean
flutter run
```

---

## Code Verification

The database now has:

**Version**: 2

**Users Table** (should have 3 rows):
- id=1, email=admin@gym.com, password=123456, role=admin
- id=2, email=trainer@gym.com, password=123456, role=trainer
- id=3, email=member@gym.com, password=123456, role=member

**Tables Created**:
- users ✅
- members ✅
- trainers ✅
- payments ✅
- workouts ✅
- progress ✅
- plans ✅
- memberPlans ✅

---

## Recommended Steps

1. **Backup**: Save any important data first
2. **Delete Database**: Remove old database file
3. **Clean Build**: `flutter clean && flutter pub get`
4. **Fresh Run**: `flutter run`
5. **Test All Logins**: Admin → Trainer → Member
6. **Verify Features**: Try all features

---

## Contact Info

If you still have issues:
- Check Flutter version: `flutter --version`
- Check device: Use actual device, not emulator if possible
- Try web: `flutter run -d chrome` to test on web
- Clear browser cache if using web

---

**Status**: All login credentials should work after database deletion
**Credentials**:
- Admin: admin@gym.com / 123456
- Trainer: trainer@gym.com / 123456
- Member: member@gym.com / 123456

**Next Step**: Delete old database and run the app fresh!
