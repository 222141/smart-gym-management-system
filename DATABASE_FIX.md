# Database Migration Fix

## Issue
You received an error: `no such table: plans`

This happened because:
- The app had an old database from before the new `plans` table was added
- SQLite databases don't auto-create new tables in existing databases

## Solution Applied ✅

Updated database migration:
- Version bumped from 1 → 2
- Added `onUpgrade` callback with full migration logic
- New tables (`plans`, `memberPlans`) created automatically
- Sample data inserted into new tables

## What to Do Now

### Option 1: Auto-Migration (Recommended)
1. Simply run the app again with the updated code
2. The database will auto-upgrade
3. New tables will be created automatically
4. All features will work

### Option 2: Clear App Data (Fresh Start)
If auto-migration doesn't work:
1. Uninstall the app
2. Run `flutter pub get`
3. Run `flutter run` again
4. Fresh database created with all tables

### Option 3: Manual Reset
If you want to completely reset:
```bash
# Delete old database file
rm ~/Library/Application Support/com.example.smartgym/gym.db  # macOS
# or
del %APPDATA%\smart_gym\gym.db  # Windows
# or
rm -rf ~/.config/smart_gym/  # Linux

# Then run app again
flutter run
```

## What Changed

### Database Version
```
Before: version: 1
After:  version: 2
```

### New Migration Handler
Added `onUpgrade` callback that:
- Checks if old database exists
- Creates missing tables (`plans`, `memberPlans`)
- Seeds sample data
- Handles errors gracefully

### Tables Created
- `plans`: 4 membership plans
- `memberPlans`: 5 member-plan assignments

## Testing

After fix:
1. Run the app
2. Login as Admin
3. Go to "Membership Plans" - should work
4. Go to "Assign Plans to Members" - should work
5. Both screens should display properly

## If Still Getting Error

Try this:
```bash
# Clear everything and rebuild
flutter clean
flutter pub get
flutter run
```

This ensures fresh build and database creation.

## Status
✅ Migration code added
✅ Auto-upgrade enabled
✅ Sample data included
✅ Error handling added

Now try running the app again!
