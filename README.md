# E-Ticketing Helpdesk - Flutter Mobile App

Aplikasi mobile Flutter untuk sistem Helpdesk Ticketing dengan fitur lengkap dan data dummy.

## 🚀 Fitur Utama

- ✅ **Autentikasi**: Login, Register, Logout dengan role-based access (User, Helpdesk, Admin)
- 🎫 **Manajemen Tiket**: Buat, lihat, update tiket dengan berbagai kategori dan prioritas
- 📊 **Dashboard**: Statistik tiket dan quick actions
- 💬 **Komentar**: Diskusi pada setiap tiket
- 🔔 **Notifikasi**: Sistem notifikasi real-time untuk update tiket
- 🎨 **Theming**: Light/Dark mode support
- 🔍 **Filter & Search**: Filter tiket berdasarkan status, prioritas, dan kategori
- 📱 **Responsive UI**: Modern dan clean design dengan Material Design 3

## 📁 Struktur Project

```
lib/
├── main.dart                          # Entry point
├── core/                              # Core layer
│   ├── app_theme.dart                 # Light & Dark theme
│   ├── app_router.dart                # Routing configuration
│   └── constants.dart                 # Colors, strings, sizes
├── models/                            # Data models
│   ├── user_model.dart
│   ├── ticket_model.dart
│   └── notification_model.dart
├── data/                              # Dummy data
│   └── dummy_data.dart
├── providers/                         # State management (Provider)
│   ├── auth_provider.dart
│   ├── ticket_provider.dart
│   ├── theme_provider.dart
│   └── notification_provider.dart
├── screens/                           # UI Screens
│   ├── splash/
│   ├── auth/
│   ├── dashboard/
│   ├── ticket/
│   ├── notification/
│   └── profile/
└── widgets/                           # Reusable widgets
    ├── status_badge.dart
    ├── ticket_card.dart
    ├── stat_card.dart
    └── custom_text_field.dart
```

## 🛠️ Teknologi

- **Flutter**: 3.19+
- **Dart**: 3.3+
- **State Management**: Provider
- **Local Storage**: SharedPreferences
- **Image Picker**: image_picker
- **Date Formatting**: intl

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  shared_preferences: ^2.3.2
  image_picker: ^1.1.2
  intl: ^0.19.0
  cupertino_icons: ^1.0.8
```

## 🎯 Akun Demo

| Role | Email | Password |
|------|-------|----------|
| User | budi@company.com | password123 |
| User | siti@company.com | password123 |
| Helpdesk | ahmad@company.com | helpdesk123 |
| Admin | diana@company.com | admin123 |

## 🚀 Cara Menjalankan

### Prerequisites

1. Flutter SDK ≥ 3.19
2. Dart ≥ 3.3
3. Android Studio / VS Code dengan Flutter & Dart extension
4. Emulator Android / iOS atau device fisik

### Installation

```bash
# 1. Install dependencies
flutter pub get

# 2. Run aplikasi (Android)
flutter run

# Run di Web (untuk testing)
flutter run -d chrome

# Run di iOS (butuh Mac)
flutter run -d ios
```

## 📱 Screenshots

### Screens yang Tersedia:

1. **Splash Screen**: Animated splash dengan branding
2. **Auth Screens**: Login & Register dengan demo accounts
3. **Dashboard**: Statistics, quick actions, recent tickets
4. **Ticket List**: List tiket dengan filter & search
5. **Ticket Detail**: Detail tiket dengan komentar
6. **Create Ticket**: Form buat tiket baru
7. **Notifications**: List notifikasi dengan mark as read
8. **Profile**: User profile dengan settings

## 🎨 Features Highlights

### State Management
- Menggunakan Provider untuk state management
- Reactive UI updates dengan Consumer widgets
- Separation of business logic dan UI

### Theming
- Light & Dark mode support
- Custom colors & typography
- Consistent design system

### Data Models
- User model dengan role-based access
- Ticket model dengan comments & status tracking
- Notification model dengan type-based styling

### Widgets
- Reusable components untuk konsistensi
- Custom text fields dengan validation
- Status badges untuk ticket priority & status
- Card widgets untuk ticket display

## 🔧 Customization

### Mengganti Warna Primary
Edit di `lib/core/constants.dart`:
```dart
class AppColors {
  static const Color primary = Color(0xFF2563EB);  // Ganti hex code ini
  // ...
}
```

### Menambah Data Dummy
Edit di `lib/data/dummy_data.dart`:
```dart
static final List<TicketModel> tickets = [
  // Tambah tiket baru di sini
];
```

### Mengubah Routing
Edit di `lib/core/app_router.dart` untuk menambah route baru.

## 📝 Notes

- **Font Poppins**: Jika belum ada font Poppins, ganti ke 'Roboto' di `app_theme.dart`
- **Image Picker**: Untuk fitur upload, tambahkan permission di `AndroidManifest.xml`
- **Backend Integration**: Siap untuk integrasi dengan API backend

## 🚀 Next Steps

1. **Backend Integration**: Ganti dummy data dengan API calls
2. **Real-time Updates**: Implement WebSocket untuk notifikasi real-time
3. **Push Notifications**: Integrasi dengan FCM (Firebase Cloud Messaging)
4. **File Upload**: Implement fitur upload attachment
5. **Advanced Filtering**: Tambah filter berdasarkan date range
6. **Export Data**: Fitur export ticket ke PDF/Excel

## 📄 Panduan Lengkap

Lihat file `PANDUAN_LENGKAP.md` untuk panduan implementasi lengkap dengan detail setiap file dan fitur.

## 👨‍💻 Development

### Coding Style
- Menggunakan effective Dart linting
- Konsistent naming convention
- Well-documented code dengan comments

### Best Practices
- Separation of concerns
- Reusable widgets
- State management dengan Provider
- Error handling & user feedback

## 🐛 Known Issues

- Font Poppins mungkin perlu di-download manual
- Image picker memerlukan permission configuration
- Web support masih dalam development

## 📞 Support

Untuk pertanyaan atau issues, silakan hubungi tim development.

---

**Happy Coding! 🚀**
