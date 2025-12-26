# Role ID Fix Summary

## 🔴 Problem Found
The Flutter app was using incorrect role IDs that didn't match the database:
- **App was using:** Seller = `'2'`, User = `'3'`
- **Database has:** Admin = `2`, User = `3`, Seller = `4`, Default = `5`

This caused the error: **"The selected role id is invalid"** when trying to register.

## ✅ Root Cause
1. **Roles table was empty** - No roles were seeded in the database
2. **Wrong role IDs** - Flutter app was using hardcoded IDs that didn't match the database

## 🔧 Fixes Applied

### 1. Seeded Database Roles
```bash
# Ran these commands:
docker exec wajha_app php artisan db:seed --class=PermissionsSeeder
docker exec wajha_app php artisan db:seed --class=RolesSeeder
```

**Result:** Database now has:
- ID 2: admin (المدير)
- ID 3: user (مستخدم) ✅
- ID 4: seller (بائع) ✅
- ID 5: default (افتراضي)

### 2. Updated Flutter App Role IDs

#### File: `lib/features/auth/register/presentation/pages/register_step_four.dart`
- **Changed:** Seller role ID from `'2'` → `'4'`
- **Kept:** User role ID as `'3'` (correct)

#### File: `lib/features/profile/presentation/pages/profile_page.dart`
- **Changed:** Seller role check from `'2'` → `'4'`
- **Kept:** User role check as `'3'` (correct)

#### File: `lib/features/auth/register/presentation/pages/register_step_two.dart`
- **Removed:** Hardcoded default role ID (was incorrectly set to `'2'`)
- **Reason:** Users select their role in step 4, and backend assigns default role (ID: 5) if none provided

## 📊 Current Role ID Mapping

| Role Name | Database ID | Flutter App | Status |
|-----------|------------|-------------|--------|
| Admin     | 2          | N/A         | ✅ Not used in registration |
| User      | 3          | `'3'`       | ✅ Correct |
| Seller    | 4          | `'4'`       | ✅ Fixed |
| Default   | 5          | N/A         | ✅ Auto-assigned by backend |

## ✅ Testing Checklist

After these fixes, registration should work:
- [ ] User can select "مستخدم عادي" (Regular User) - uses role ID 3 ✅
- [ ] User can select "بائع-تاجر" (Seller/Merchant) - uses role ID 4 ✅
- [ ] Registration completes without "role id is invalid" error
- [ ] Profile page displays correct role name

## 🚀 Next Steps

1. **Hot Restart Flutter App:**
   - Press `q` in terminal to stop
   - Run `flutter run` again
   - Test registration with both role types

2. **Verify Registration Works:**
   - Try creating account as "Regular User" (role ID 3)
   - Try creating account as "Seller/Merchant" (role ID 4)
   - Both should work without errors

## 📝 Notes

- The backend validation rule: `'role_id' => 'nullable|integer|exists:roles,id'`
- If `role_id` is not provided, backend assigns default role (ID: 5)
- Users can change their role later using `/auth/users/change-role` endpoint

## 🔍 How to Verify Role IDs in Database

If you need to check role IDs again:
```bash
docker exec wajha_app php artisan tinker --execute="print_r(\Spatie\Permission\Models\Role::all(['id', 'name', 'name_en'])->toArray());"
```

