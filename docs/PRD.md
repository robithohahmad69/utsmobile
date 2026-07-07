# PRD - UTS Mobile E-Ticketing Helpdesk System

## 📋 Project Overview
**Application Name**: UTS Mobile - E-Ticketing Helpdesk  
**Version**: 1.0.0  
**Platform**: Flutter (Android/iOS)  
**Backend**: Supabase (PostgreSQL + Auth + Real-time)  
**Architecture**: Provider State Management + iOS Minimalist Design  

## 🎯 Business Objectives
Primary goal: Streamline IT support ticket management within UTS organization through mobile-first approach.

### Key Problems Solved
- **Centralized Issue Tracking**: Replace fragmented email/communication channels
- **Mobile Accessibility**: Enable ticket creation and monitoring on-the-go
- **Real-time Updates**: Instant notifications for ticket status changes
- **Accountability**: Clear assignment and resolution tracking
- **Analytics**: Management visibility into support performance

## 👥 User Personas

### 1. End Users (Employees/Students)
- **Primary need**: Quick issue reporting and tracking
- **Pain points**: Unclear ticket status, lack of updates
- **Key features**: Create tickets, view status, add comments

### 2. Helpdesk Staff
- **Primary need**: Efficient ticket management and resolution
- **Pain points**: Missing ticket information, priority confusion
- **Key features**: View all tickets, update status, assign tickets, add resolutions

### 3. Administrators
- **Primary need**: Oversight and user management
- **Pain points**: Lack of analytics, user access issues
- **Key features**: Dashboard analytics, user management, system configuration

## 🔧 Core Features

### 1. Authentication System
**Implemented**: ✅ Complete
- Email/password registration and login
- Role-based access control (User, Helpdesk, Admin)
- Session persistence with SharedPreferences
- Secure password handling

**User Roles**:
- `user`: Can create/view own tickets
- `helpdesk`: Can view/update all tickets, assign tickets
- `admin`: Full access + user management

### 2. Dashboard System
**Implemented**: ✅ Complete with iOS-style widgets
- Personalized statistics based on user role
- Real-time ticket metrics (Total, Open, In Progress, Resolved)
- Visual charts using FL Chart
- Role-specific widgets:
  - **Users**: My tickets overview
  - **Helpdesk**: Assigned tickets, performance metrics
  - **Admin**: System-wide analytics, user statistics

### 3. Ticket Management
**Implemented**: ✅ Complete with workflow automation
- **Create**: Subject, description, category, priority, attachments
- **Categories**: Hardware, Software, Network, Other
- **Priorities**: Low, Medium, High, Urgent
- **Status Workflow**: Open → Assigned → On Progress → Closed
- **Features**:
  - Automatic status transitions via database triggers
  - File attachments (image picker)
  - Comment threads with internal/external visibility
  - Resolution notes
  - Time tracking (created, updated, resolved, closed timestamps)

### 4. User Management (Admin Only)
**Implemented**: ✅ Complete with role picker
- Create new users with role selection
- Edit user information
- Reset user passwords
- Activate/deactivate users
- View user statistics by role

### 5. Notification System
**Implemented**: ✅ Complete with real-time updates
- Real-time notifications via Supabase real-time
- Ticket status change alerts
- Assignment notifications
- Comment notifications
- Notification history screen
- Read/unread status tracking

### 6. Profile Management
**Implemented**: ✅ Complete
- View profile information
- Edit profile details
- Change password
- Avatar management
- Department and position tracking

## 🎨 Design System
**Design Philosophy**: iOS Minimalist

### Key Design Principles
- **Minimalist UI**: Clean, uncluttered interfaces
- **iOS Typography**: SF Pro Display fonts via Google Fonts
- **Color System**: Adaptive light/dark themes with iOS-standard colors
- **Spacing**: Consistent 8pt grid system
- **Rounded Corners**: 12-16pt border radius
- **Subtle Shadows**: Soft elevation without neumorphism

### Theme Architecture
- **Light Theme**: Clean whites and subtle grays
- **Dark Theme**: True blacks and dark grays (not gray-wash)
- **System Colors**: iOS standard (blue for primary, green for success, etc.)
- **Adaptive Icons**: SF Symbols equivalents

## 🗄️ Database Architecture

### Core Tables
```sql
-- Users Table
users (id, full_name, email, phone, role, department, position, avatar, is_active, created_at)

-- Tickets Table  
tickets (id, title, description, category, priority, status, created_by, assigned_to, created_at, updated_at, resolved_at, closed_at, resolution, attachments)

-- Comments Table
comments (id, ticket_id, user_id, comment, is_internal, created_at)

-- Notifications Table
notifications (id, user_id, title, message, type, ticket_id, is_read, created_at)
```

### Database Features
- **RLS Policies**: Role-based row level security
- **Triggers**: Automatic status updates and timestamps
- **Real-time**: Subscriptions for tickets and notifications
- **Indexes**: Optimized queries for common filters

## 📱 Screen Architecture

### Main Navigation
**Bottom Navigation Bar** (iOS-style):
- **Beranda**: Dashboard screen
- **Tiket**: Ticket list and create
- **Notifikasi**: Notification center
- **Profil**: User profile and settings

### Screen List
1. **Splash Screen**: App initialization
2. **Auth Screens**: Login, Register
3. **Dashboard**: Role-based overview
4. **Ticket Screens**: List, Detail, Create
5. **Admin Screens**: User management, admin dashboard
6. **Profile Screens**: View, Edit, Change password
7. **Notification Screen**: Notification history

## 🔐 Security Implementation
- **Supabase Auth**: JWT-based authentication
- **RLS Policies**: Database-level access control
- **Role-based UI**: Different features based on user role
- **Secure Storage**: SharedPreferences for session data
- **Input Validation**: Client-side validation + server-side constraints

## 📊 Analytics & Reporting
**Dashboard Metrics**:
- Total tickets count
- Active tickets breakdown by status
- Resolution time tracking
- User activity statistics
- Performance charts (bar charts, pie charts)

**Admin Analytics**:
- User creation trends
- Role distribution
- Helpdesk performance metrics
- System-wide ticket statistics

## 🚀 Performance Considerations
- **Lazy Loading**: Pagination for ticket lists
- **Caching**: Provider state management reduces API calls
- **Optimistic UI**: Immediate UI updates with server sync
- **Real-time**: Only subscribed tables trigger updates
- **Image Optimization**: Compressed attachments

## 🔄 Future Enhancements (Phase 2)
- Push notifications via FCM/APNs
- Ticket escalation workflows
- SLA (Service Level Agreement) tracking
- Knowledge base integration
- Advanced reporting and export
- Chat support integration
- Voice/video attachment support
- Offline mode support

## 📐 Technical Specifications

### Dependencies
```yaml
- flutter: SDK
- provider: ^6.1.2 (State management)
- supabase_flutter: ^2.0.0 (Backend)
- shared_preferences: ^2.3.2 (Local storage)
- image_picker: ^1.1.2 (Attachments)
- google_fonts: ^6.1.0 (Typography)
- fl_chart: ^0.66.0 (Charts)
- intl: ^0.19.0 (Date formatting)
```

### Minimum Requirements
- **Android**: API 21+ (Android 5.0)
- **iOS**: iOS 11+
- **Network**: Internet connection required
- **Storage**: 50MB + attachments

## 🎯 Success Metrics
- **User Adoption**: 80% of organization using app within 3 months
- **Response Time**: Average ticket acknowledgment < 2 hours
- **Resolution Time**: Average ticket resolution < 24 hours
- **User Satisfaction**: >4.0/5.0 rating
- **System Uptime**: >99% availability

## 📝 Compliance & Standards
- **Data Privacy**: User data stored securely in Supabase EU/US regions
- **Accessibility**: WCAG 2.1 AA compliant color contrasts
- **Code Quality**: Flutter linting rules enforced
- **Version Control**: Git-based development workflow

---

**Document Version**: 1.0  
**Last Updated**: 2026-07-06  
**Status**: Implementation Complete - Ready for Production Deployment
