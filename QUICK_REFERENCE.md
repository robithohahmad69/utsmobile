# 🚀 Quick Reference - Neumorphic Design System

## 🎨 Quick Widget Guide

### **Container Widgets**

```dart
// Basic raised container
NeuBox(child: YourWidget())

// Pressed/inset container
NeuBox(isPressed: true, child: YourWidget())

// Inset container (untuk text fields)
NeuBox(isInset: true, child: YourWidget())
```

### **Buttons**

```dart
// Primary button (gradient orange)
NeuButton(
  isPrimary: true,
  onPressed: () {},
  child: Text('Submit'),
)

// Secondary button (neumorphic)
NeuButton(
  onPressed: () {},
  child: Text('Cancel'),
)

// Icon button
NeuIconButton(
  icon: Icons.favorite,
  onPressed: () {},
)
```

### **Cards**

```dart
// Tappable card
NeuCard(
  onTap: () {},
  child: YourContent(),
)
```

### **Input Fields**

```dart
CustomTextField(
  label: 'Email',
  hint: 'Enter email',
  prefixIcon: Icons.email,
  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
)

// Search field
SearchTextField(
  hint: 'Search...',
  onChanged: (value) {},
)

// Dropdown
DropdownTextField(
  label: 'Category',
  items: [
    DropdownMenuItem(value: 'hw', child: Text('Hardware')),
  ],
  onChanged: (value) {},
)
```

### **Badges**

```dart
StatusBadge(status: 'Open')
PriorityBadge(priority: 'High')
CategoryBadge(category: 'Software')
GlowBadge(text: 'New', color: AppColors.primaryAccent)
```

---

## 🎨 Colors

```dart
// Backgrounds
AppColors.background  // #1E1E1E - Main background
AppColors.surface     // #252525 - Cards, containers

// Accents
AppColors.primaryAccent    // #D4520A - Primary orange
AppColors.secondaryAccent  // #E8671A - Light orange

// Text
AppColors.textPrimary   // #F0F0F0 - Headings
AppColors.textSecondary // #9E9E9E - Body text
AppColors.textMuted     // #6B6B6B - Muted text

// Shadows
AppColors.shadowDark  // #141414 - Dark shadow
AppColors.shadowLight // #2C2C2C - Light shadow

// Status
AppColors.statusOpen       // #D4520A - Orange
AppColors.statusInProgress // #F59E0B - Amber
AppColors.statusResolved   // #6B7280 - Grey
AppColors.statusClosed     // #4B5563 - Dark grey

// Priority
AppColors.priorityLow     // #10B981 - Green
AppColors.priorityMedium  // #F59E0B - Amber
AppColors.priorityHigh    // #EF4444 - Red
AppColors.priorityUrgent  // #DC2626 - Dark red
```

---

## 📐 Sizes

```dart
// Border Radius
AppSizes.radiusSmall   // 8px
AppSizes.radiusMedium  // 12px
AppSizes.radiusLarge   // 16px
AppSizes.radiusXLarge  // 20px
AppSizes.radiusPill    // 50px (full)

// Font Sizes
AppSizes.fontSmall      // 12px
AppSizes.fontMedium     // 14px
AppSizes.fontLarge      // 16px
AppSizes.fontXLarge     // 18px
AppSizes.fontXXLarge    // 20px
AppSizes.fontXXXLarge   // 24px

// Spacing
AppSizes.marginSmall   // 8px
AppSizes.marginMedium  // 16px
AppSizes.marginLarge   // 24px
AppSizes.paddingSmall  // 8px
AppSizes.paddingMedium // 16px
AppSizes.paddingLarge  // 24px

// Icons
AppSizes.iconSmall   // 16px
AppSizes.iconMedium  // 24px
AppSizes.iconLarge   // 32px
```

---

## 🔀 Navigation

```dart
// Navigate ke main screen dengan bottom nav
AppRouter.navigateToMain(context);

// Navigate ke specific tab
AppRouter.navigateToMain(context, initialIndex: 0);  // Home
AppRouter.navigateToMain(context, initialIndex: 1);  // Tickets
AppRouter.navigateToMain(context, initialIndex: 2);  // Notifications
AppRouter.navigateToMain(context, initialIndex: 3);  // Profile

// Navigate ke ticket detail
AppRouter.navigateToTicketDetail(context, ticketId: 'TKT001');

// Navigate ke create ticket
AppRouter.navigateToCreateTicket(context);

// Navigate back
AppRouter.navigateBack(context);
```

---

## 🎯 Common Patterns

### **Screen Structure**

```dart
Scaffold(
  backgroundColor: AppColors.background,
  body: SafeArea(
    child: YourContent(),
  ),
  floatingActionButton: NeuButton(
    isPrimary: true,
    onPressed: () {},
    child: Icon(Icons.add),
  ),
)
```

### **List with Neumorphic Cards**

```dart
ListView.builder(
  padding: EdgeInsets.all(AppSizes.marginMedium),
  itemCount: items.length,
  itemBuilder: (context, index) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.marginMedium),
      child: NeuCard(
        onTap: () {},
        child: YourCardContent(),
      ),
    );
  },
)
```

### **Form with Neumorphic Fields**

```dart
Form(
  child: Column(
    children: [
      CustomTextField(
        label: 'Email',
        prefixIcon: Icons.email,
        validator: (value) {},
      ),
      SizedBox(height: AppSizes.marginMedium),
      CustomTextField(
        label: 'Password',
        obscureText: true,
        prefixIcon: Icons.lock,
        validator: (value) {},
      ),
      SizedBox(height: AppSizes.marginLarge),
      NeuButton(
        isPrimary: true,
        onPressed: () {},
        child: Text('Submit'),
      ),
    ],
  ),
)
```

### **Statistics Grid**

```dart
StatGrid(
  title: 'Statistics',
  items: [
    StatCardData(
      title: 'Total',
      value: '100',
      icon: Icons.confirmation_number,
      iconColor: AppColors.primaryAccent,
    ),
    // ... more items
  ],
)
```

---

## ⚡ Quick Tips

1. **Use NeuBox** untuk container dengan depth effect
2. **Use NeuCard** untuk tappable cards dengan animation
3. **Use NeuButton** untuk buttons (isPrimary untuk gradient)
4. **Use CustomTextField** untuk form inputs
5. **Use Status/Priority/CategoryBadge** untuk badges
6. **Always use AppColors** untuk consistent coloring
7. **Always use AppSizes** untuk consistent sizing
8. **Navigate ke MainScreen** bukan Dashboard setelah login

---

## 🐛 Common Issues

**Problem: Font Poppins error**
```dart
// Solution: Comment fontFamily di app_theme.dart
// atau add font ke pubspec.yaml
```

**Problem: Bottom nav tidak muncul**
```dart
// Solution: Pastikan navigate ke MainScreen
AppRouter.navigateToMain(context); // ✅
AppRouter.navigateToDashboard(context); // ❌
```

**Problem: Widget terlalu gelap/terang**
```dart
// Solution: Cek AppColors.background vs AppColors.surface
// Background = #1E1E1E (lebih gelap)
// Surface = #252525 (lebih terang, untuk cards)
```

---

## 📚 File Locations

```
lib/
├── core/
│   ├── constants.dart           # Colors, sizes, shadows
│   ├── app_theme.dart           # Theme configuration
│   └── app_router.dart          # Routes & navigation
├── widgets/
│   ├── neu_box.dart             # Neumorphic containers ⭐
│   ├── custom_text_field.dart   # Neumorphic inputs
│   ├── status_badge.dart        # Neumorphic badges
│   ├── ticket_card.dart         # Ticket cards
│   └── stat_card.dart           # Stat cards
├── screens/
│   ├── main_screen.dart         # Bottom nav ⭐
│   ├── dashboard/               # Dashboard screen
│   ├── auth/                    # Login/Register
│   └── ...
```

---

## ✅ Checklist

Sebelum running app:
- [ ] `flutter pub get` sudah dijalankan
- [ ] Font Poppins tersedia (atau comment fontFamily)
- [ ] Tidak ada error di imports
- [ ] Routes menggunakan MainScreen
- [ ] Theme menggunakan AppTheme.neumorphicTheme

Happy coding! 🚀
