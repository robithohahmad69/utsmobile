# 🚀 UTS Mobile Admin API Testing - Quick Start Guide

## 🔑 Your Postman API Key
```
YOUR_POSTMAN_API_KEY_HERE
```

**To get your API key:**
1. Login to Postman at https://web.postman.co/
2. Click your profile icon → Settings → API Keys
3. Create a new API key or use existing one
4. Replace `YOUR_POSTMAN_API_KEY_HERE` with your actual key

## ⚡ 3 Ways to Test Admin APIs

### Method 1: Postman CLI (Recommended for automation)

#### Step 1: Login with your API Key
```powershell
postman login --with-api-key
# Enter: YOUR_POSTMAN_API_KEY_HERE
```

#### Step 2: Import Collection and Environment
```powershell
# Navigate to project directory
cd "C:\laragon\www\uts mobile"

# Import the files
postman collection import uts-mobile-admin-collection.json
postman environment import uts-mobile-env.json
```

#### Step 3: Run Tests
```powershell
# Run the collection
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin"

# Or use the automated script
.\run_postman_tests.bat
```

### Method 2: Postman Desktop App (Easiest)

#### Step 1: Download Postman
- Go to https://www.postman.com/downloads/
- Install Postman for Windows

#### Step 2: Import Files
1. Open Postman
2. Click "Import" in the top left
3. Select these files from `C:\laragon\www\uts mobile\`:
   - `uts-mobile-admin-collection.json`
   - `uts-mobile-env.json`

#### Step 3: Select Environment
1. Click the environment dropdown (top right)
2. Select "UTS Mobile Admin"

#### Step 4: Run Requests
1. Open "UTS Mobile Admin APIs" collection
2. Run requests in order:
   - 1. Admin Login (run this first!)
   - 2. Get All Users
   - 3. Get All Tickets
   - 4. Create New User
   - 5. Update User Status

### Method 3: PowerShell Script (No Postman needed)

```powershell
# Navigate to project directory
cd "C:\laragon\www\uts mobile"

# Run the test script
.\test_admin_apis.ps1

# Or use the batch file
.\test_admin_apis.bat
```

## 📊 What Gets Tested

### Admin APIs Tested:
1. ✅ **Admin Login** - Authentication with admin credentials
2. ✅ **Get All Users** - Admin-only user list access
3. ✅ **Get All Tickets** - Admin view of all tickets
4. ✅ **Create User** - Admin user creation capability
5. ✅ **Update User** - Admin user modification capability

### Expected Results:
```
✅ Login successful - Token received
✅ Get users - 3 users returned
✅ Get tickets - Tickets list returned (may be empty)
✅ Create user - New user created (201 status)
✅ Update user - User updated successfully (200 status)
```

## 🔧 Troubleshooting

### Postman CLI Not Found
**Solution**: Use Postman Desktop App or PowerShell script instead

### API Key Issues
**Solution**: Make sure you're using your own API key from Postman Settings → API Keys

### Login Failures
**Solution**: Verify admin credentials:
```
Email: admintest1@mail.com
Password: gedongombo
```

### 403 Forbidden Errors
**Solution**: 
1. Make sure you ran "1. Admin Login" first
2. Check that admin account is active
3. Verify JWT token is valid

### PowerShell Execution Policy
**Solution**:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 📁 Files Created for You

### In Project Root:
- `uts-mobile-admin-collection.json` - Postman collection
- `uts-mobile-env.json` - Environment variables
- `test_admin_apis.ps1` - PowerShell test script
- `test_admin_apis.bat` - Batch test script
- `run_postman_tests.bat` - Postman CLI runner

### In Documentation:
- `docs/POSTMAN_CLI_QUICKSTART.md` - This guide
- `docs/POSTMAN_SETUP_GUIDE.md` - Detailed Postman guide
- `docs/API_DOCUMENTATION_GUIDE.md` - Full API reference

## 🎯 Quick Test Commands

### PowerShell (No Postman):
```powershell
cd "C:\laragon\www\uts mobile"
.\test_admin_apis.ps1
```

### Postman CLI:
```powershell
cd "C:\laragon\www\uts mobile"
postman login --with-api-key
# Enter your API key
postman collection import uts-mobile-admin-collection.json
postman environment import uts-mobile-env.json
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin"
```

### Postman Desktop:
1. Import `uts-mobile-admin-collection.json`
2. Import `uts-mobile-env.json`
3. Select "UTS Mobile Admin" environment
4. Click "Run" on the collection
5. Watch the tests execute

## ✅ Success Indicators

When everything works, you'll see:
- ✅ All 5 API requests return 200/201 status
- ✅ Access token is saved and used automatically
- ✅ User data is retrieved successfully
- ✅ New users can be created
- ✅ Admin privileges confirmed

## 🚀 Next Steps

1. **Run First Test**: Start with the PowerShell script to verify everything works
2. **Explore APIs**: Use Postman Desktop to explore individual endpoints
3. **Automate**: Use Postman CLI for automated testing
4. **Integrate**: Add these tests to your CI/CD pipeline

---

## 📞 Support

**Active Admin Account**: admintest1@mail.com / gedongombo
**API Key**: Get your own from Postman Settings → API Keys
**Base URL**: https://hgabbhhaerpihwejxjdc.supabase.co

**Created**: 2026-07-07  
**Status**: Ready for API testing! 🎉