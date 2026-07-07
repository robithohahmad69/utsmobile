# 📋 UTS Mobile E-Ticketing Helpdesk - Comprehensive Project Report

## 🎯 Project Overview

### Application Information
- **Name**: UTS Mobile - E-Ticketing Helpdesk System
- **Version**: 1.0.0
- **Platform**: Flutter (Android/iOS)
- **Backend**: Supabase (PostgreSQL + Auth + Real-time)
- **Architecture**: Provider State Management + iOS Minimalist Design
- **Status**: Production Ready

### Business Purpose
Streamline IT support ticket management within UTS organization through a mobile-first approach, replacing fragmented communication channels with a centralized, real-time ticketing system.

### Core Problems Solved
- **Centralized Issue Tracking**: Replaces email/fragmented communication
- **Mobile Accessibility**: Enable ticket creation and monitoring on-the-go
- **Real-time Updates**: Instant notifications for status changes
- **Accountability**: Clear assignment and resolution tracking
- **Analytics**: Management visibility into support performance

---

## 👥 User Roles and Permissions

### 1. **User** (Regular Employee/Student)
**Primary Purpose**: End users who experience IT issues and need support

**Permissions**:
- ✅ Create new tickets
- ✅ View own tickets only
- ✅ Add comments to own tickets
- ✅ Receive notifications about own tickets
- ✅ Update own profile
- ❌ Cannot view other users' tickets
- ❌ Cannot assign tickets
- ❌ Cannot access admin features

**Key Workflows**:
1. Login → Dashboard → Create Ticket → Monitor Status → Add Comments → Receive Resolution

### 2. **Helpdesk** (IT Support Staff)
**Primary Purpose**: IT staff responsible for resolving tickets

**Permissions**:
- ✅ View all tickets in system
- ✅ Assign tickets to themselves or others
- ✅ Update ticket status and priority
- ✅ Add comments and resolutions
- ✅ View user information
- ✅ Receive assignment notifications
- ❌ Cannot create users
- ❌ Cannot access admin analytics

**Key Workflows**:
1. Login → Dashboard → View All Tickets → Assign Ticket → Update Status → Add Resolution → Close Ticket

### 3. **Admin** (System Administrator)
**Primary Purpose**: Full system access and user management

**Permissions**:
- ✅ All helpdesk permissions
- ✅ Create and manage users
- ✅ Assign roles (User/Helpdesk/Admin)
- ✅ Access system-wide analytics
- ✅ View all statistics and metrics
- ✅ Override any ticket
- ✅ System configuration

**Key Workflows**:
1. Login → Admin Dashboard → User Management → Create Users → Monitor System Analytics → Override Tickets if needed

---

## 🔄 Complete Application Flow

### User Journey Flowchart (PlantUML)

```plantuml
@startuml UTS Mobile Complete User Flow
skinparam backgroundColor #FEFEFE
skinparam activityBorderColor #007AFF
skinparam activityBackgroundColor #E3F2FD

title UTS Mobile E-Ticketing - Complete User Flow

start

:Launch App;
:Splash Screen;

:Check Authentication Status;

if (User Logged In?) then (Yes)
    :Navigate to Dashboard;
else (No)
    :Show Login Screen;
    
    :Enter Email & Password;
    
    if (Valid Credentials?) then (Yes)
        :Authenticate with Supabase;
        :Get User Role & Profile;
        :Save Session Token;
        :Navigate to Role-Based Dashboard;
    else (No)
        :Show Error Message;
        :Return to Login;
        stop
    endif
endif

:Display Role-Based Dashboard;

partition "User Role" {
    :View Personal Ticket Stats;
    :See Own Tickets Only;
    
    :Click "Create Ticket";
    :Fill Ticket Form;
    :Submit Ticket;
    
    :View Ticket Detail;
    :Add Comments;
    :Upload Attachments;
    :Monitor Status Changes;
    
    :Receive Notifications;
    :View Resolution;
    :Close Notification;
}

partition "Helpdesk Role" {
    :View All System Tickets;
    :See Assignment Stats;
    
    :Browse All Tickets;
    :Filter by Status/Priority;
    
    :Click Ticket to Assign;
    :Set Status to "Assigned"/"On Progress";
    :Add Comments/Updates;
    
    :View User Information;
    :Add Resolution Notes;
    :Close Ticket;
    
    :Receive Assignment Notifications;
}

partition "Admin Role" {
    :View System Analytics;
    :See User Statistics;
    :View Performance Metrics;
    
    :Access User Management;
    :Create New Users;
    :Assign Roles;
    :Activate/Deactivate Users;
    
    :Monitor All Activities;
    :Override Any Ticket;
    :View System Health;
}

:Continuous Real-time Updates;
:Receive Live Notifications;

if (User Clicks Profile?) then (Yes)
    :Show Profile Menu;
    
    switch (Menu Choice)
        case (View Profile)
            :Display User Information;
        case (Edit Profile)
            :Update Profile Details;
        case (Change Password)
            :Change Password Form;
        case (Logout)
            :Clear Session;
            :Return to Login;
            stop
    endswitch
endif

:App Backgrounds/Minimizes;
:Keep Real-time Subscriptions Active;

:User Reopens App;
:Check Session Validity;

if (Session Valid?) then (Yes)
    :Return to Last Screen;
else (No)
    :Return to Login;
    stop
endif

stop

legend right
  |Blue Flow| User Role|
  |Green Flow| Helpdesk Role|
  |Purple Flow| Admin Role|
endlegend

@enduml
```

### Authentication Flow (PlantUML)

```plantuml
@startuml Authentication Flow
skinparam activityBorderColor #007AFF
skinparam activityBackgroundColor #E3F2FD

title User Authentication Flow

start

:User Opens App;
:Splash Screen;

:Check Local Storage;

if (Has Saved Token?) then (Yes)
    :Validate Token with Supabase;
    
    if (Token Valid?) then (Yes)
        :Fetch User Profile;
        :Determine User Role;
        :Navigate to Dashboard;
        stop
    else (No/Expired)
        :Clear Invalid Token;
        :Show Login Screen;
    endif
    
else (No)
    :Show Login Screen;
endif

:User Enters Credentials;
:Email: user@uts.edu;
:Password: ********;

:Submit Login Request;

:Supabase Authentication;
:POST /auth/v1/token;

if (Authentication Successful?) then (Yes)
    :Receive JWT Token;
    :Receive User Data;
    
    :Check User Role;
    
    switch (Role Type)
        case (user)
            :Navigate to User Dashboard;
        case (helpdesk)
            :Navigate to Helpdesk Dashboard;
        case (admin)
            :Navigate to Admin Dashboard;
    endswitch
    
    :Save Token Locally;
    :Initialize Real-time Subscriptions;
    
else (No/Invalid)
    :Show Error Message;
    :Highlight Invalid Fields;
    :Allow Retry;
endif

stop

@enduml
```

---

## 🔐 Role-Based Access Control Matrix

| Feature | User | Helpdesk | Admin | Description |
|---------|------|----------|-------|-------------|
| **Authentication** | ✅ | ✅ | ✅ | Login with email/password |
| **View Dashboard** | ✅ (Personal) | ✅ (All Tickets) | ✅ (System Analytics) | Role-based dashboard |
| **Create Tickets** | ✅ | ✅ | ✅ | Create new support tickets |
| **View Own Tickets** | ✅ | ✅ | ✅ | See tickets you created |
| **View All Tickets** | ❌ | ✅ | ✅ | See all system tickets |
| **Assign Tickets** | ❌ | ✅ | ✅ | Assign tickets to staff |
| **Update Status** | ❌ (Own only) | ✅ (All) | ✅ (All) | Change ticket status |
| **Add Comments** | ✅ (Own) | ✅ (All) | ✅ (All) | Comment on tickets |
| **Close Tickets** | ❌ | ✅ | ✅ | Close resolved tickets |
| **User Management** | ❌ | ❌ | ✅ | Create/manage users |
| **System Analytics** | ❌ | ❌ | ✅ | View system statistics |
| **Admin Settings** | ❌ | ❌ | ✅ | System configuration |

---

## 📱 Detailed Screen Flows per Role

### 1. **User Role - Complete Flow**

#### 1.1 Login Process
```
Login Screen → Email/Password Input → Authentication → User Dashboard
```

**Login Screen Features**:
- Email input field with validation
- Password input field (hidden)
- "Forgot Password" link
- "Don't have account? Register" link
- Login button with loading state
- Error messages for invalid credentials

#### 1.2 User Dashboard
```
Dashboard Elements:
┌─────────────────────────────────────┐
│  UTS Mobile - User Dashboard        │
├─────────────────────────────────────┤
│  👤 Welcome, [User Name]            │
│  📊 Your Ticket Statistics          │
│  ┌───────────────────────────────┐  │
│  │ Total: 5                      │  │
│  │ Open: 2  In Progress: 1      │  │
│  │ Resolved: 2                   │  │
│  └───────────────────────────────┘  │
│  📝 Your Recent Tickets            │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12345 - Laptop issue      │  │
│  │ Status: Open                  │  │
│  │ Priority: High                │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
```

**User Dashboard Features**:
- Personal welcome message
- Personal ticket statistics (only own tickets)
- Recent tickets list (own tickets only)
- Quick "Create Ticket" button
- Navigation to ticket details

#### 1.3 Create Ticket Flow
```
Dashboard → Click "Create Ticket" → Ticket Form → Submit → Ticket Detail
```

**Create Ticket Screen**:
```plantuml
@startuml Create Ticket Form
skinparam activityBorderColor #007AFF
skinparam activityBackgroundColor #E3F2FD

title User Create Ticket Flow

start

:From Dashboard;
:Click "Create Ticket" Button;

:Display Ticket Form;

partition "Required Fields" {
    :Subject (Title);
    :Description;
    :Category (Hardware/Software/Network/Other);
    :Priority (Low/Medium/High/Urgent);
}

partition "Optional Fields" {
    :Attachments (Images);
    :Additional Comments;
}

:User Fills Form;

:Validation Check;
if (All Required Fields Filled?) then (Yes)
    :Enable Submit Button;
else (No)
    :Keep Submit Disabled;
    :Show Required Field Indicators;
endif

:Click Submit;

:Create Ticket API Call;
:POST /rest/v1/tickets;

if (Creation Successful?) then (Yes)
    :Show Success Message;
    :Navigate to New Ticket Detail;
    :Send Notification to Helpdesk;
else (No)
    :Show Error Message;
    :Keep Form Data;
endif

stop

@enduml
```

#### 1.4 Ticket Monitoring Flow
```
Ticket List → Select Ticket → View Details → Add Comments → Receive Updates
```

**Ticket Detail Screen**:
- Ticket information (ID, subject, status, priority)
- Assignment information (who's handling it)
- Description and comments thread
- Attachment display
- Add comment functionality
- Status change notifications
- Timeline of updates

### 2. **Helpdesk Role - Complete Flow**

#### 2.1 Helpdesk Dashboard
```
Login → Helpdesk Dashboard → All Tickets View → Assignment Management
```

**Helpdesk Dashboard Features**:
- System-wide ticket statistics
- Ticket assignment overview
- Priority ticket highlighting
- Performance metrics
- Quick action buttons

**Helpdesk Dashboard Layout**:
```
┌─────────────────────────────────────┐
│  UTS Mobile - Helpdesk Dashboard    │
├─────────────────────────────────────┤
│  👤 Welcome, Helpdesk Staff         │
│  📊 System Ticket Statistics         │
│  ┌───────────────────────────────┐  │
│  │ Total: 25                    │  │
│  │ Open: 10  Assigned: 8       │  │
│  │ On Progress: 5  Closed: 2    │  │
│  └───────────────────────────────┘  │
│  ⚡ High Priority Tickets          │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12345 - Server down       │  │
│  │ Status: Open  Priority: Urgent│  │
│  │ [Assign to Me] [Assign Other] │  │
│  └───────────────────────────────┘  │
│  📋 My Assigned Tickets           │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12346 - Network issue     │  │
│  │ Status: On Progress           │  │
│  │ [Update Status] [Add Comment] │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
```

#### 2.2 Ticket Assignment Flow
```plantuml
@startuml Ticket Assignment Flow
skinparam activityBorderColor #4CAF50
skinparam activityBackgroundColor #E8F5E9

title Helpdesk Ticket Assignment Flow

start

:View All Tickets;
:Select Unassigned Ticket;

:View Ticket Details;
:User Information;
:Issue Description;
:Priority Level;

:Assignment Decision;

if (Can I Handle This?) then (Yes)
    :Assign to Self;
    :Set Status to "Assigned";
else (No/Better Suited for Others)
    :View Available Helpdesk Staff;
    :Select Appropriate Person;
    :Assign to Selected Person;
    :Set Status to "Assigned";
endif

:Send Notification to Assignee;
:Update Ticket Timestamp;

if (Start Working Immediately?) then (Yes)
    :Change Status to "On Progress";
    :Add Initial Comment;
else (No)
    :Keep Status as "Assigned";
endif

:Return to Dashboard;
:See Updated Assignment;

stop

@enduml
```

#### 2.3 Ticket Resolution Flow
```
Assigned Ticket → Work on Issue → Add Updates → Resolve → Close
```

**Resolution Process**:
1. **Assessment**: Review ticket details and user comments
2. **Investigation**: Diagnose the issue
3. **Action**: Perform troubleshooting/fixes
4. **Updates**: Add progress comments
5. **Resolution**: Document solution
6. **Closure**: Mark as resolved and close

### 3. **Admin Role - Complete Flow**

#### 3.1 Admin Dashboard
```
Login → Admin Dashboard → System Overview → User Management
```

**Admin Dashboard Features**:
- System-wide analytics
- User statistics by role
- Performance metrics
- System health indicators
- Quick access to user management

**Admin Dashboard Layout**:
```
┌─────────────────────────────────────┐
│  UTS Mobile - Admin Dashboard       │
├─────────────────────────────────────┤
│  👤 Welcome, Administrator          │
│  📊 System Analytics                 │
│  ┌───────────────────────────────┐  │
│  │ Total Users: 15               │  │
│  │ Active: 12  Inactive: 3       │  │
│  │ Admin: 3  Helpdesk: 5         │  │
│  │ Regular Users: 7              │  │
│  └───────────────────────────────┘  │
│  🎫 Ticket Analytics               │
│  ┌───────────────────────────────┐  │
│  │ Total Tickets: 25             │  │
│  │ Avg Resolution Time: 4.2 hrs  │  │
│  │ Open: 10  Resolved: 15        │  │
│  └───────────────────────────────┘  │
│  ⚡ Quick Actions                  │
│  [Create User] [View All Tickets] │
│  [User Management] [System Logs]  │
└─────────────────────────────────────┘
```

#### 3.2 User Management Flow
```plantuml
@startuml User Management Flow
skinparam activityBorderColor #9C27B0
skinparam activityBackgroundColor #F3E5F5

title Admin User Management Flow

start

:Access User Management;
:View All Users List;

partition "User Actions" {
    if (Action Needed?) then (Create User)
        :Click "Create User";
        :Fill User Form;
        :Assign Role (User/Helpdesk/Admin);
        :Set Initial Status;
        :Submit Creation;
        
    elseif (Update User)
        :Select User;
        :Edit User Information;
        :Update Role if Needed;
        :Change Active Status;
        :Save Changes;
        
    elseif (Deactivate User)
        :Select User;
        :Confirm Deactivation;
        :Set Status to Inactive;
        :User Cannot Login;
    endif
}

:Send Notification if Required;
:Update User Database;

if (View Statistics?) then (Yes)
    :See User Creation Trends;
    :View Role Distribution;
    :Check Active vs Inactive;
endif

:Return to Admin Dashboard;

stop

@enduml
```

---

## 🖥️ Screen-by-Screen Documentation

### Screen 1: Splash Screen
**Purpose**: App initialization and authentication check

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│           [UTS Logo]                │
│                                     │
│      UTS Mobile                     │
│   E-Ticketing Helpdesk              │
│                                     │
│           Loading...                │
└─────────────────────────────────────┘
```

**Features**:
- UTS logo and branding
- App name and description
- Loading animation
- Background authentication check
- Auto-navigation based on login status

**Technical Details**:
- Duration: 2-3 seconds
- Background: Validates stored JWT token
- Navigation: Directs to login or appropriate dashboard

---

### Screen 2: Login Screen
**Purpose**: User authentication

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│           [UTS Logo]                │
│                                     │
│         Welcome Back                │
│      Sign in to continue            │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 📧 Email                    │   │
│  │ user@uts.edu                │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🔒 Password                 │   │
│  │ ••••••••••••               │   │
│  └─────────────────────────────┘   │
│                                     │
│  Forgot Password?                   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      Sign In                │   │
│  └─────────────────────────────┘   │
│                                     │
│  Don't have an account? Register    │
└─────────────────────────────────────┘
```

**Features**:
- Email input with validation
- Password input with show/hide toggle
- Remember me option
- Forgot password link
- Sign in button with loading state
- Register link for new users
- Error message display

**Role Impact**:
- Authentication determines dashboard destination
- User role retrieved from Supabase auth metadata
- Session token stored for subsequent API calls

---

### Screen 3: Registration Screen
**Purpose**: New user account creation (admin-controlled)

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│         Create Account              │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 👤 Full Name                │   │
│  │ John Doe                   │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 📧 Email                    │   │
│  │ john@uts.edu                │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 📱 Phone Number             │   │
│  │ 08123456789                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🏢 Department               │   │
│  │ Information Technology       │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 💼 Position                 │   │
│  │ Staff                       │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🔒 Password                 │   │
│  │ ••••••••••••               │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 🔐 Confirm Password         │   │
│  │ ••••••••••••               │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      Create Account          │   │
│  └─────────────────────────────┘   │
│                                     │
│  Already have an account? Sign In   │
└─────────────────────────────────────┘
```

**Features**:
- Full name input
- Email input with validation
- Phone number input
- Department selection/dropdown
- Position input
- Password with strength indicator
- Confirm password with match validation
- Terms and conditions checkbox
- Create account button
- Sign in link for existing users

**Admin Role Impact**:
- New users created with "user" role by default
- Admin can modify roles later via user management
- Email uniqueness enforced
- Account activation status

---

### Screen 4: User Dashboard
**Purpose**: Personal ticket overview and management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ☰  UTS Mobile              🔔👤   │
├─────────────────────────────────────┤
│  👋 Welcome, John Doe!              │
│                                     │
│  📊 Your Ticket Statistics          │
│  ┌───────────────────────────────┐  │
│  │ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐│  │
│  │ │  5  │ │  2  │ │  1  │ │  2  ││  │
│  │ │Total│ │ Open│ │Prog.│ │Res. ││  │
│  │ └─────┘ └─────┘ └─────┘ └─────┘│  │
│  └───────────────────────────────┘  │
│                                     │
│  🎫 Your Recent Tickets             │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12345                     │  │
│  │ Laptop cannot connect to WiFi │  │
│  │ Status: 🔵 Open              │  │
│  │ Priority: 🔴 High           │  │
│  │ Created: 2 hours ago         │  │
│  │ [View Details]               │  │
│  ├───────────────────────────────┤  │
│  │ 🎫 #12346                     │  │
│  │ Printer not working           │  │
│  │ Status: 🟡 On Progress       │  │
│  │ Priority: 🟢 Medium          │  │
│  │ Assigned to: Mike Helpdesk   │  │
│  │ [View Details]               │  │
│  └───────────────────────────────┘  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      ➕ Create New Ticket     │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
│  🏠  │  🎫  │  🔔  │  👤          │
└─────────────────────────────────────┘
```

**Features**:
- Personalized welcome message
- Personal ticket statistics (own tickets only)
- Recent tickets list with status indicators
- Quick create ticket button
- Bottom navigation bar
- Real-time status updates
- Pull-to-refresh functionality

**Role Limitations**:
- ❌ Cannot see other users' tickets
- ❌ Cannot access system analytics
- ❌ Cannot manage users
- ✅ Only personal ticket visibility

---

### Screen 5: Helpdesk Dashboard
**Purpose**: System-wide ticket management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ☰  UTS Mobile              🔔👤   │
├─────────────────────────────────────┤
│  👋 Welcome, Mike Helpdesk!         │
│                                     │
│  📊 System Ticket Statistics         │
│  ┌───────────────────────────────┐  │
│  │ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐│  │
│  │ │ 25  │ │ 10  │ │  8  │ │  7  ││  │
│  │ │Total│ │ Open│ │Assg.│ │Prog.││  │
│  │ └─────┘ └─────┘ └─────┘ └─────┘│  │
│  └───────────────────────────────┘  │
│                                     │
│  ⚡ Urgent Tickets                  │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12350                     │  │
│  │ Server down - Emergency!      │  │
│  │ Status: 🔴 Urgent            │  │
│  │ Priority: 🔴 Urgent          │  │
│  │ [Assign to Me] [View Details]│  │
│  └───────────────────────────────┘  │
│                                     │
│  📋 All System Tickets             │
│  ┌───────────────────────────────┐  │
│  │ 🔍 [Search tickets...]        │  │
│  │ 🔽 Filter: Status ▼          │  │
│  │ 🔽 Priority ▼                │  │
│  └───────────────────────────────┘  │
│                                     │
│  ┌───────────────────────────────┐  │
│  │ 🎫 #12345                     │  │
│  │ Laptop WiFi issue             │  │
│  │ User: John Doe                │  │
│  │ Status: 🔵 Open              │  │
│  │ [Assign] [View Details]       │  │
│  ├───────────────────────────────┤  │
│  │ 🎫 #12346                     │  │
│  │ Printer not working           │  │
│  │ User: Jane Smith              │  │
│  │ Status: 🟡 On Progress       │  │
│  │ Assigned: You                 │  │
│  │ [Update] [Add Comment]        │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
│  🏠  │  🎫  │  🔔  │  👤          │
└─────────────────────────────────────┘
```

**Features**:
- System-wide ticket statistics
- High priority ticket highlighting
- All tickets view (not just own)
- Ticket assignment capabilities
- Advanced filtering and search
- Performance metrics
- Batch operations

**Helpdesk Privileges**:
- ✅ View all users' tickets
- ✅ Assign tickets to any helpdesk staff
- ✅ Update ticket statuses
- ✅ Add resolution notes
- ✅ Close resolved tickets
- ❌ Cannot create users
- ❌ Cannot access admin settings

---

### Screen 6: Admin Dashboard
**Purpose**: System oversight and user management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ☰  UTS Mobile              🔔👤   │
├─────────────────────────────────────┤
│  👋 Welcome, Admin!                 │
│                                     │
│  📊 System Analytics                │
│  ┌───────────────────────────────┐  │
│  │ ┌──────────┐ ┌──────────────┐ │  │
│  │ │ 15 Users│ │ 25 Tickets   │ │  │
│  │ └──────────┘ └──────────────┘ │  │
│  │ ┌──────────┐ ┌──────────────┐ │  │
│  │ │ 12 Active│ │ 4.2h Avg     │ │  │
│  │ │ 3 Inactive│ Resolution   │ │  │
│  │ └──────────┘ └──────────────┘ │  │
│  └───────────────────────────────┘  │
│                                     │
│  👥 User Statistics                 │
│  ┌───────────────────────────────┐  │
│  │ 🎨 Admin: 3                    │  │
│  │ 🔧 Helpdesk: 5                 │  │
│  │ 👤 Users: 7                    │  │
│  │ [Manage Users]                │  │
│  └───────────────────────────────┘  │
│                                     │
│  ⚡ Recent Activities               │
│  ┌───────────────────────────────┐  │
│  │ ✅ New user created: helpdesk3 │  │
│  │ 🎫 Ticket #12350 escalated    │  │
│  │ ⚠️ System load: 85%           │  │
│  └───────────────────────────────┘  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ ➕ Create User  👥 User Mgmt │   │
│  │ 🎫 All Tickets  📊 Reports   │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
│  🏠  │  🎫  │  🔔  │  👤          │
└─────────────────────────────────────┘
```

**Features**:
- Complete system analytics
- User management overview
- Performance metrics and KPIs
- Recent activity monitoring
- Quick access to all admin functions
- System health indicators
- Security notifications

**Admin Full Access**:
- ✅ Create and manage users
- ✅ Assign system roles
- ✅ View all system data
- ✅ Access comprehensive analytics
- ✅ Override any ticket
- ✅ System configuration
- ✅ Security audit logs

---

### Screen 7: Create Ticket Screen
**Purpose**: New ticket creation (all roles)

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ← Create New Ticket        [✨]   │
├─────────────────────────────────────┤
│                                     │
│  📝 Ticket Details                  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Subject*                     │   │
│  │ Laptop cannot connect to... │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Description*                │   │
│  │ My laptop suddenly cannot   │   │
│  │ connect to the WiFi network.│   │
│  │ I have tried restarting...  │   │
│  │                             │   │
│  └─────────────────────────────┘   │
│                                     │
│  Category*                          │
│  ┌─────────────────────────────┐   │
│  │ [Hardware] [Software]       │   │
│  │ [Network] [Other]           │   │
│  └─────────────────────────────┘   │
│                                     │
│  Priority*                          │
│  ┌─────────────────────────────┐   │
│  │ [Low] [Medium] [High]       │   │
│  │ [Urgent]                    │   │
│  └─────────────────────────────┘   │
│                                     │
│  📎 Attachments (Optional)          │
│  ┌─────────────────────────────┐   │
│  │         [+ Add Image]        │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │         Submit Ticket         │   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
```

**Features**:
- Subject/title input
- Detailed description textarea
- Category selection (Hardware/Software/Network/Other)
- Priority level selection (Low/Medium/High/Urgent)
- Image attachment support
- Form validation
- Submit button with loading state
- Draft saving capability

**Role Variations**:
- **User**: Creates ticket as themselves
- **Helpdesk**: Can create tickets on behalf of users
- **Admin**: Can create tickets with system-level context

---

### Screen 8: Ticket Detail Screen
**Purpose**: Comprehensive ticket view and management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ← Ticket #12345          [🔔][⋮]   │
├─────────────────────────────────────┤
│  📝 Laptop cannot connect to WiFi   │
│                                     │
│  ┌───────────────────────────────┐  │
│  │ 📊 Ticket Information          │  │
│  │ Status: 🔵 Open               │  │
│  │ Priority: 🔴 High             │  │
│  │ Category: 💻 Hardware         │  │
│  │ Created: 2 hours ago           │  │
│  │ Assigned: Not assigned yet     │  │
│  └───────────────────────────────┘  │
│                                     │
│  👤 Reported by John Doe            │
│  📧 john@uts.edu                    │
│  🏢 IT Department                   │
│                                     │
│  📄 Description                      │
│  My laptop suddenly cannot connect  │
│  to the WiFi network. I have tried │
│  restarting multiple times and...   │
│                                     │
│  📎 Attachments                     │
│  ┌─────────────────────────────┐   │
│  │ [🖼️ screenshot1.jpg]         │   │
│  │ [🖼️ error_photo.jpg]        │   │
│  └─────────────────────────────┘   │
│                                     │
│  💬 Comments (3)                    │
│  ┌───────────────────────────────┐  │
│  │ 👤 John Doe                    │  │
│  │ Additional info: The issue... │  │
│  │ 1 hour ago                    │  │
│  ├───────────────────────────────┤  │
│  │ 🔧 Mike Helpdesk              │  │
│  │ I'm looking into this issue. │  │
│  │ Please restart your router.  │  │
│  │ 30 min ago                    │  │
│  └───────────────────────────────┘  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 💬 Add Comment...             │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ [✅ Mark Resolved] [❌ Close]│   │
│  └─────────────────────────────┘   │
└─────────────────────────────────────┘
```

**Features**:
- Complete ticket information
- Status and priority indicators
- User information display
- Description and attachments
- Comments thread with timestamps
- Add comment functionality
- Status change actions (for helpdesk/admin)
- Real-time updates
- Share/export options

**Role-Based Actions**:
- **User**: Can add comments, view status, receive updates
- **Helpdesk**: Can assign, update status, add resolution, close ticket
- **Admin**: Full access plus override capabilities

---

### Screen 9: User Management Screen (Admin Only)
**Purpose**: User creation and management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ← User Management         [➕ User]│
├─────────────────────────────────────┤
│                                     │
│  🔍 Search users...                 │
│  🔽 Role: All ▼  🔽 Status: All ▼  │
│                                     │
│  👥 All Users (15)                   │
│  ┌───────────────────────────────┐  │
│  │ 👤 John Doe                    │  │
│  │ 📧 john@uts.edu               │  │
│  │ 🏢 IT Department               │  │
│  │ 👤 User  ✅ Active            │  │
│  │ [Edit] [Deactivate] [Reset PW]│  │
│  ├───────────────────────────────┤  │
│  │ 👤 Mike Helpdesk              │  │
│  │ 📧 mike@uts.edu               │  │
│  │ 🏢 IT Support                 │  │
│  │ 🔧 Helpdesk  ✅ Active        │  │
│  │ [Edit] [Deactivate] [Reset PW]│  │
│  ├───────────────────────────────┤  │
│  │ 👤 Jane Admin                 │  │
│  │ 📧 jane@uts.edu               │  │
│  │ 🏢 Administration             │  │
│  │ 🎨 Admin  ✅ Active           │  │
│  │ [Edit] [Deactivate] [Reset PW]│  │
│  ├───────────────────────────────┤  │
│  │ 👤 Tom Inactive               │  │
│  │ 📧 tom@uts.edu                │  │
│  │ 🏢 HR Department              │  │
│  │ 👤 User  ❌ Inactive         │  │
│  │ [Edit] [Activate] [Reset PW] │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
```

**Features**:
- User list with search and filter
- Role-based filtering
- Status filtering (active/inactive)
- Create new user button
- Edit user information
- Activate/deactivate users
- Reset user passwords
- Role modification
- Bulk operations
- User statistics

**Admin-Only Access**:
- ✅ Create users with role assignment
- ✅ Modify user roles
- ✅ Activate/deactivate accounts
- ✅ Reset passwords
- ✅ View all user information
- ❌ Other roles cannot access this screen

---

### Screen 10: Notification Center
**Purpose**: Centralized notification management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ← Notifications            [Mark ✓]│
├─────────────────────────────────────┤
│                                     │
│  🔔 Recent Notifications (5 new)    │
│  ┌───────────────────────────────┐  │
│  │ 🔵 New                       │  │
│  │ Ticket #12345 status updated  │  │
│  │ Your ticket is now "On       │  │
│  │ Progress" - Mike Helpdesk    │  │
│  │ 5 min ago                    │  │
│  │ [View Ticket]                │  │
│  ├───────────────────────────────┤  │
│  │ 🟢 Assigned                  │  │
│  │ New ticket assigned to you   │  │
│  │ Ticket #12346 - Printer...  │  │
│  │ 15 min ago                   │  │
│  │ [View Ticket]                │  │
│  ├───────────────────────────────┤  │
│  │ 🟢 Comment                   │  │
│  │ New comment on ticket #12343 │  │
│  │ John Doe added: "Thank you..."│  │
│  │ 1 hour ago                   │  │
│  │ [View Ticket]                │  │
│  ├───────────────────────────────┤  │
│  │ 🟢 Resolution                │  │
│  │ Ticket #12342 resolved        │  │
│  │ "Updated WiFi driver and..."  │  │
│  │ 2 hours ago                  │  │
│  │ [View Ticket]                │  │
│  └───────────────────────────────┘  │
│                                     │
│  📋 Earlier Notifications           │
│  ┌───────────────────────────────┐  │
│  │ ⚪ Ticket #12340 closed       │  │
│  │ Yesterday                    │  │
│  │ [View Ticket]                │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
```

**Features**:
- Real-time notification updates
- Notification categorization (status, assignment, comment, resolution)
- Read/unread status indicators
- Mark all as read functionality
- Direct navigation to related tickets
- Notification history
- Filter by notification type
- Delete old notifications

**Role-Specific Notifications**:
- **User**: Own ticket updates, comments, resolutions
- **Helpdesk**: Assignments, all ticket updates, system alerts
- **Admin**: All notifications plus user management, system events

---

### Screen 11: Profile Screen
**Purpose**: User profile management

**Placeholder Description**:
```
┌─────────────────────────────────────┐
│  ← Profile                          │
├─────────────────────────────────────┤
│                                     │
│      ┌─────────────────────────┐   │
│      │                          │   │
│      │        [JD]             │   │
│      │    John Doe             │   │
│      │                          │   │
│      └─────────────────────────┘   │
│      [Edit Profile Photo]          │
│                                     │
│  👤 John Doe                        │
│  📧 john@uts.edu                    │
│  🏢 IT Department                   │
│  💼 Staff                           │
│  👤 User                            │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ 📱 08123456789               │   │
│  │ ✅ Active Account            │   │
│  │ 📅 Joined: Jan 2024          │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      Edit Profile             │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      Change Password          │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │      Logout                  │   │
│  └─────────────────────────────┘   │
│                                     │
│  Version 1.0.0                     │
│  © 2024 UTS Mobile                 │
└─────────────────────────────────────┘
```

**Features**:
- Profile picture display and edit
- User information overview
- Account status
- Join date
- Edit profile functionality
- Change password
- Logout button
- App version information
- Terms and privacy links

**Profile Management**:
- All roles can edit their own profile
- All roles can change their password
- All roles can logout
- Profile changes synced with database

---

## 🔗 Complete Feature Relationship Matrix

### Feature Access by Role

```plantuml
@startuml Role Feature Matrix
skinparam activityBorderColor #007AFF
skinparam activityBackgroundColor #E3F2FD

title Role-Feature Access Matrix

|User Role| User |
|Helpdesk Role| Helpdesk |
|Admin Role| Admin |

start

:Authentication;
|User Role|
:✅ Can Login;
|Helpdesk Role|
:✅ Can Login;
|Admin Role|
:✅ Can Login;

partition "Ticket Management" {
    :Create Tickets;
    |User Role|
    :✅ Own Tickets;
    |Helpdesk Role|
    :✅ Any Tickets;
    |Admin Role|
    :✅ Any Tickets;
    
    :View Tickets;
    |User Role|
    :✅ Own Only;
    |Helpdesk Role|
    :✅ All Tickets;
    |Admin Role|
    :✅ All Tickets;
    
    :Assign Tickets;
    |User Role|
    :❌ No Access;
    |Helpdesk Role|
    :✅ To Any Helpdesk;
    |Admin Role|
    :✅ To Anyone;
    
    :Update Status;
    |User Role|
    :❌ No Access;
    |Helpdesk Role|
    :✅ Own Assignments;
    |Admin Role|
    :✅ Any Ticket;
}

partition "User Management" {
    :Create Users;
    |User Role|
    :❌ No Access;
    |Helpdesk Role|
    :❌ No Access;
    :Admin Role|
    :✅ Full Access;
    
    :Manage Roles;
    |User Role|
    :❌ No Access;
    |Helpdesk Role|
    :❌ No Access;
    :Admin Role|
    :✅ Full Access;
}

partition "Analytics" {
    :View Analytics;
    |User Role|
    :❌ No Access;
    |Helpdesk Role|
    :❌ No Access;
    :Admin Role|
    :✅ Full Access;
}

stop

@enduml
```

---

## 📊 Database Relationships and Flow

### Entity Relationship Overview (PlantUML)

```plantuml
@startuml Database Relationships
skinparam entityBorderColor #007AFF
skinparam entityBackgroundColor #E3F2FD

title UTS Mobile Database Relationships

entity "users" as user {
  *id : UUID <<generated>>
  --
  *full_name : VARCHAR(255)
  *email : VARCHAR(255) <<unique>>
  *phone : VARCHAR(20)
  *role : VARCHAR(20) <<user,helpdesk,admin>>
  department : VARCHAR(100)
  position : VARCHAR(100)
  avatar : TEXT
  *is_active : BOOLEAN
  *created_at : TIMESTAMP
}

entity "tickets" as ticket {
  *id : UUID <<generated>>
  --
  *title : VARCHAR(255)
  *description : TEXT
  *category : VARCHAR(50) <<Hardware,Software,Network,Other>>
  *priority : VARCHAR(20) <<Low,Medium,High,Urgent>>
  *status : VARCHAR(20) <<Open,Assigned,On Progress,Closed>>
  *created_by : UUID <<FK>>
  assigned_to : UUID <<FK>>
  *created_at : TIMESTAMP
  *updated_at : TIMESTAMP
  resolved_at : TIMESTAMP
  closed_at : TIMESTAMP
  resolution : TEXT
  attachments : TEXT[]
}

entity "comments" as comment {
  *id : UUID <<generated>>
  --
  *ticket_id : UUID <<FK>>
  *user_id : UUID <<FK>>
  *comment : TEXT
  is_internal : BOOLEAN
  *created_at : TIMESTAMP
}

entity "notifications" as notification {
  *id : UUID <<generated>>
  --
  *user_id : UUID <<FK>>
  *title : VARCHAR(255)
  *message : TEXT
  *type : VARCHAR(50)
  ticket_id : UUID <<FK>>
  *is_read : BOOLEAN
  *created_at : TIMESTAMP
}

user ||--o{ ticket : "creates"
user ||--o{ ticket : "assigned to"
user ||--o{ comment : "writes"
user ||--o{ notification : "receives"
ticket ||--o{ comment : "has"
ticket ||--o{ notification : "triggers"

legend right
  |PK | Primary Key|
  |FK | Foreign Key|
  |<< >>| Enum values|
endlegend

@enduml
```

---

## 🚀 Real-time Data Flow (PlantUML)

```plantuml
@startuml Real-time Data Flow
skinparam activityBorderColor #FF9800
skinparam activityBackgroundColor #FFF3E0

title Real-time Data Flow Architecture

start

:User Action;

partition "Client Side" {
    :Flutter App;
    :User Creates Ticket;
    :Provider State Update;
    :UI Optimistic Update;
}

partition "API Layer" {
    :Supabase REST API;
    :POST /rest/v1/tickets;
    :Authentication Check;
    :RLS Policy Validation;
    :Database Operation;
}

partition "Database" {
    :PostgreSQL Database;
    :Insert Ticket Record;
    :Trigger Status Updates;
    :Create Notification Records;
}

partition "Real-time Layer" {
    :Supabase Real-time;
    :Detect Database Change;
    :Broadcast to Subscribers;
}

partition "Client Notification" {
    :WebSocket Connection;
    :Receive Change Event;
    :Update Provider State;
    :Refresh UI Components;
    :Show Notification Badge;
}

:Helpdesk Receives Notification;
:Admin Dashboard Updates;

stop

@enduml
```

---

## 📱 Screen Navigation Flow (PlantUML)

```plantuml
@startuml Screen Navigation
skinparam activityBorderColor #4CAF50
skinparam activityBackgroundColor #E8F5E9

title Complete Screen Navigation Flow

start

:App Launch;

if (Has Valid Session?) then (Yes)
    :Role-Based Dashboard;
    
    switch (User Role)
        case (user)
            :User Dashboard;
            if (Action?) then (Create Ticket)
                :Create Ticket Screen;
                :Submit → Return to Dashboard;
            elseif (View Ticket)
                :Ticket Detail Screen;
                if (Helpdesk/Admin?) then (Yes)
                    :Update Status Available;
                endif
                :Add Comments → Return to Dashboard;
            endif
            :User Profile;
            
        case (helpdesk)
            :Helpdesk Dashboard;
            if (Action?) then (View All Tickets)
                :All Tickets List;
                :Ticket Detail Screen;
                :Assign Ticket;
                :Update Status;
                :Add Resolution;
                :Close Ticket;
            elseif (User Profile)
                :User Profile Screen;
            endif
            
        case (admin)
            :Admin Dashboard;
            if (Action?) then (User Management)
                :User List Screen;
                :Create/Edit User Screen;
            elseif (Analytics)
                :System Analytics Screen;
            elseif (View Tickets)
                :All Tickets (with override);
            endif
    endswitch
    
else (No/Invalid)
    :Login Screen;
    if (Action?) then (Login)
        :Authentication;
        :Go to Dashboard;
    elseif (Register)
        :Registration Screen;
        :Create Account;
        :Go to Login;
    endif
endif

:Notification Center;
:View Notifications;
:Mark as Read;

stop

@enduml
```

---

## 🎯 Key Technical Implementation Points

### Authentication & Authorization
- **JWT Tokens**: Stored in SharedPreferences after login
- **Role Verification**: Checked on every API call via Supabase Auth
- **RLS Policies**: Database-level access control
- **Session Management**: Auto-refresh and expiry handling

### Real-time Features
- **Supabase Subscriptions**: WebSocket-based real-time updates
- **Provider Integration**: State updates across all listeners
- **Notification System**: In-app notifications with badge counts
- **Optimistic UI**: Immediate UI updates with server sync

### Data Management
- **Provider Pattern**: State management across the app
- **Local Caching**: Frequently accessed data stored locally
- **Offline Support**: Basic functionality without network
- **Background Sync**: Automatic data synchronization

### Security Measures
- **Input Validation**: Client-side + server-side validation
- **SQL Injection Prevention**: Parameterized queries via Supabase
- **XSS Protection**: Sanitized user inputs
- **Role-based UI**: Different interfaces per user type

---

## 📈 Success Metrics and KPIs

### User Adoption Metrics
- **Daily Active Users**: Number of unique users per day
- **Ticket Creation Rate**: Average tickets per user per week
- **App Retention**: User return rate within 7 days

### Support Performance Metrics
- **Response Time**: Average time to first assignment
- **Resolution Time**: Average time from creation to closure
- **User Satisfaction**: Rating scale (1-5) on closed tickets

### System Health Metrics
- **Uptime**: System availability percentage
- **API Response Time**: Average API call duration
- **Error Rate**: Failed request percentage

---

## 🎨 Design System Implementation

### iOS Minimalist Design Principles
- **Typography**: SF Pro Display fonts
- **Color Palette**: iOS system colors with adaptive themes
- **Spacing**: 8pt grid system
- **Border Radius**: 12-16pt for modern rounded look
- **Shadows**: Subtle elevation without neumorphism
- **Animations**: Smooth transitions (200-300ms)

### Theme Architecture
- **Light Theme**: Clean whites and light grays
- **Dark Theme**: True blacks and dark grays
- **System Colors**: 
  - Primary: #007AFF (Blue)
  - Success: #34C759 (Green)
  - Warning: #FF9500 (Orange)
  - Error: #FF3B30 (Red)

---

## 🔧 Technical Architecture Summary

### Frontend Stack
- **Framework**: Flutter 3.3.0+
- **State Management**: Provider 6.1.2
- **Charts**: FL Chart 0.66.0
- **Fonts**: Google Fonts 6.1.0
- **Networking**: Supabase Flutter 2.0.0

### Backend Stack
- **Platform**: Supabase Cloud
- **Database**: PostgreSQL 15
- **Authentication**: Supabase Auth
- **Real-time**: Supabase Real-time
- **Storage**: Supabase Storage (for attachments)

### Development Tools
- **IDE**: Android Studio / VS Code
- **Version Control**: Git
- **Package Manager**: Flutter Pub
- **API Testing**: Postman CLI

---

## 📝 Conclusion

The UTS Mobile E-Ticketing Helpdesk system represents a comprehensive, role-based ticket management solution built with modern mobile development practices. The application successfully addresses the core need for centralized IT support management while providing an intuitive, responsive user experience.

### Key Achievements
- ✅ Complete role-based access control system
- ✅ Real-time ticket management and notifications
- ✅ iOS minimalist design implementation
- ✅ Comprehensive admin functionality
- ✅ Scalable database architecture
- ✅ Production-ready codebase

### Future Enhancement Opportunities
- 📱 Push notification integration (FCM/APNs)
- 📊 Advanced reporting and export capabilities
- 🔍 Knowledge base integration
- 💬 Chat support functionality
- 🌐 Offline mode support
- 📈 SLA tracking and management

---

**Document Version**: 1.0  
**Created**: 2026-07-07  
**Project Status**: Production Ready  
**Active Admin**: admintest1@mail.com / gedongombo  

---

*This comprehensive documentation provides complete visibility into the UTS Mobile E-Ticketing Helpdesk system architecture, functionality, and implementation details.*