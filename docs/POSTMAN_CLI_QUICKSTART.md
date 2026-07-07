# Postman CLI Quickstart - UTS Mobile Admin APIs

## 🔑 Your Postman API Key
```
YOUR_POSTMAN_API_KEY_HERE
```

**To get your API key:**
1. Login to Postman at https://web.postman.co/
2. Click your profile icon → Settings → API Keys  
3. Create a new API key or use existing one
4. Replace `YOUR_POSTMAN_API_KEY_HERE` with your actual key

## 🚀 Windows Setup Instructions

### Step 1: Install Postman CLI
Since you're on Windows, you have two options:

#### Option A: Download Postman Desktop (Recommended)
1. Go to https://www.postman.com/downloads/
2. Download and install Postman for Windows
3. Open Postman and login with your account
4. The CLI will be available after installation

#### Option B: Use Web Version
1. Go to https://web.postman.co/
2. Login with your Postman account
3. Use the web interface for testing

### Step 2: Login with API Key
```powershell
# In PowerShell or Command Prompt
postman login --with-api-key

# When prompted, enter your API key:
YOUR_POSTMAN_API_KEY_HERE
```

### Step 3: Create Environment for UTS Mobile APIs

Create a file named `uts-mobile-env.json`:

```json
{
  "name": "UTS Mobile Admin",
  "values": [
    {
      "key": "base_url",
      "value": "https://hgabbhhaerpihwejxjdc.supabase.co",
      "enabled": true
    },
    {
      "key": "admin_email",
      "value": "admintest1@mail.com",
      "enabled": true
    },
    {
      "key": "admin_password",
      "value": "gedongombo",
      "enabled": true
    },
    {
      "key": "api_key",
      "value": "sb_publishable_dQKpT8DuFkNZXSMGTsXJoA_Hm1Sb4rU",
      "enabled": true
    },
    {
      "key": "admin_access_token",
      "value": "",
      "enabled": true
    },
    {
      "key": "user_id",
      "value": "",
      "enabled": true
    }
  ],
  "_postman_variable_scope": "environment"
}
```

### Step 4: Create Collection for Admin APIs

Create a file named `uts-mobile-admin-collection.json`:

```json
{
  "info": {
    "name": "UTS Mobile Admin APIs",
    "description": "Admin API testing for UTS Mobile E-Ticketing Helpdesk"
  },
  "item": [
    {
      "name": "1. Admin Login",
      "request": {
        "method": "POST",
        "header": [
          {
            "key": "Content-Type",
            "value": "application/json"
          }
        ],
        "url": {
          "raw": "{{base_url}}/auth/v1/token?grant_type=password",
          "host": ["{{base_url}}"],
          "path": ["auth", "v1", "token"],
          "query": [
            {
              "key": "grant_type",
              "value": "password"
            }
          ]
        },
        "body": {
          "mode": "raw",
          "raw": "{\"email\":\"{{admin_email}}\",\"password\":\"{{admin_password}}\"}"
        }
      },
      "event": [
        {
          "listen": "test",
          "script": {
            "exec": [
              "pm.test(\"Status is 200\", function () {",
              "    pm.response.to.have.status(200);",
              "});",
              "",
              "pm.test(\"Returns access token\", function () {",
              "    var jsonData = pm.response.json();",
              "    pm.expect(jsonData.access_token).to.exist;",
              "    pm.environment.set('admin_access_token', jsonData.access_token);",
              "    pm.environment.set('user_id', jsonData.user.id);",
              "    console.log('Token saved: ' + jsonData.access_token.substring(0, 20) + '...');",
              "    console.log('User ID: ' + jsonData.user.id);",
              "});"
            ]
          }
        }
      ]
    },
    {
      "name": "2. Get All Users (Admin Only)",
      "request": {
        "method": "GET",
        "header": [
          {
            "key": "apikey",
            "value": "{{api_key}}"
          },
          {
            "key": "Authorization",
            "value": "Bearer {{admin_access_token}}"
          },
          {
            "key": "Prefer",
            "value": "return=representation"
          }
        ],
        "url": {
          "raw": "{{base_url}}/rest/v1/users",
          "host": ["{{base_url}}"],
          "path": ["rest", "v1", "users"]
        }
      },
      "event": [
        {
          "listen": "test",
          "script": {
            "exec": [
              "pm.test(\"Status is 200\", function () {",
              "    pm.response.to.have.status(200);",
              "});",
              "",
              "pm.test(\"Returns users array\", function () {",
              "    var jsonData = pm.response.json();",
              "    pm.expect(jsonData).to.be.an('array');",
              "    console.log('Total users: ' + jsonData.length);",
              "    ",
              "    // Log each user",
              "    jsonData.forEach(function(user) {",
              "        var status = user.is_active ? 'Active' : 'Inactive';",
              "        console.log('User: ' + user.full_name + ' (' + user.email + ') - ' + status);",
              "    });",
              "});"
            ]
          }
        }
      ]
    },
    {
      "name": "3. Get All Tickets (Admin View)",
      "request": {
        "method": "GET",
        "header": [
          {
            "key": "apikey",
            "value": "{{api_key}}"
          },
          {
            "key": "Authorization",
            "value": "Bearer {{admin_access_token}}"
          }
        ],
        "url": {
          "raw": "{{base_url}}/rest/v1/tickets",
          "host": ["{{base_url}}"],
          "path": ["rest", "v1", "tickets"]
        }
      },
      "event": [
        {
          "listen": "test",
          "script": {
            "exec": [
              "pm.test(\"Status is 200\", function () {",
              "    pm.response.to.have.status(200);",
              "});",
              "",
              "pm.test(\"Returns tickets array\", function () {",
              "    var jsonData = pm.response.json();",
              "    pm.expect(jsonData).to.be.an('array');",
              "    console.log('Total tickets: ' + jsonData.length);",
              "});"
            ]
          }
        }
      ]
    },
    {
      "name": "4. Create New User (Admin)",
      "request": {
        "method": "POST",
        "header": [
          {
            "key": "apikey",
            "value": "{{api_key}}"
          },
          {
            "key": "Authorization",
            "value": "Bearer {{admin_access_token}}"
          },
          {
            "key": "Content-Type",
            "value": "application/json"
          },
          {
            "key": "Prefer",
            "value": "return=representation"
          }
        ],
        "url": {
          "raw": "{{base_url}}/rest/v1/users",
          "host": ["{{base_url}}"],
          "path": ["rest", "v1", "users"]
        },
        "body": {
          "mode": "raw",
          "raw": "{\"full_name\":\"Test Helpdesk Staff\",\"email\":\"test_helpdesk@uts.edu\",\"phone\":\"081234567891\",\"role\":\"helpdesk\",\"department\":\"IT Support\",\"position\":\"Helpdesk Staff\",\"is_active\":true}"
        }
      },
      "event": [
        {
          "listen": "test",
          "script": {
            "exec": [
              "pm.test(\"User created successfully\", function () {",
              "    pm.response.to.have.status(201);",
              "    var jsonData = pm.response.json();",
              "    pm.environment.set('new_user_id', jsonData.id);",
              "    console.log('Created user ID: ' + jsonData.id);",
              "});"
            ]
          }
        }
      ]
    }
  ]
}
```

### Step 5: Import and Run

```powershell
# Import the environment
postman environment import uts-mobile-env.json

# Import the collection
postman collection import uts-mobile-admin-collection.json

# Run the collection
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin"

# Or run with your specific collection ID if you have it
postman collection run <collection-id> -e <environment-id>
```

## 🎯 Quick Test Commands

Once you're logged in with your API key, you can run these commands:

```powershell
# List all collections
postman collection list

# List all environments
postman environment list

# Run a specific collection
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin"

# Run with verbose output
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin" --verbose

# Run with specific iteration count
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin" -n 3
```

## 🔧 Alternative: Use PowerShell Script

If Postman CLI doesn't work, you can use the PowerShell script I created:

```powershell
# Navigate to project directory
cd "C:\laragon\www\uts mobile"

# Run the test script
.\test_admin_apis.ps1

# Or use the batch file
.\test_admin_apis.bat
```

## 🐛 Troubleshooting

### Postman CLI Not Found
```powershell
# Install Postman Desktop first, then restart terminal
# Or use the web version at https://web.postman.co/
```

### API Key Issues
```powershell
# Make sure you're using the correct API key format
postman login --with-api-key
# Enter: YOUR_POSTMAN_API_KEY_HERE
```

### Collection Not Found
```powershell
# Import the collection first
postman collection import uts-mobile-admin-collection.json

# Then run it
postman collection run "UTS Mobile Admin APIs" -e "UTS Mobile Admin"
```

## ✅ Success Indicators

When everything works correctly, you should see:
- ✅ Admin Login: Returns access token
- ✅ Get Users: Returns array of 3 users
- ✅ Get Tickets: Returns tickets array (may be empty)
- ✅ Create User: Returns 201 status with new user ID

---

**API Key**: Get your own from Postman Settings → API Keys
**Active Admin**: admintest1@mail.com / gedongombo
**Documentation**: Updated 2026-07-07