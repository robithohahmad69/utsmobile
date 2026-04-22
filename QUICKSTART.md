# 🚀 Quick Start Guide - E-Ticketing Helpdesk

## Langkah Cepat Menjalankan Project

### 1️⃣ Install Dependencies
```bash
flutter pub get
```

### 2️⃣ Run Application
```bash
# Android Emulator/Device
flutter run

# Web Browser
flutter run -d chrome
```

### 3️⃣ Login dengan Akun Demo

Pilih salah satu akun demo di halaman login:

**Role: User**
- Email: `budi@company.com`
- Password: `password123`

**Role: Helpdesk**
- Email: `ahmad@company.com`
- Password: `helpdesk123`

**Role: Admin**
- Email: `diana@company.com`
- Password: `admin123`

### 4️⃣ Explore Features

**Dashboard**
- Lihat statistik tiket
- Quick actions untuk buat tiket
- Recent tickets list

**Tickets**
- Lihat semua tiket
- Filter by status, priority, category
- Search tiket
- Buat tiket baru
- Lihat detail & komentar
- Update status tiket

**Notifications**
- Lihat semua notifikasi
- Mark as read
- Real-time updates

**Profile**
- Lihat informasi akun
- Toggle dark/light mode
- Logout

## 📋 Checklist Sebelum Running

- [ ] Flutter sudah terinstall
- [ ] Android SDK sudah terinstall
- [ ] Emulator sudah running atau device terhubung
- [ ] Dependencies sudah terinstall (`flutter pub get`)

## 🔧 Troubleshooting

### Font Poppins Error
Jika ada error font Poppins:
1. Buka `lib/core/app_theme.dart`
2. Ubah `fontFamily: 'Poppins'` menjadi `fontFamily: 'Roboto'`
3. Atau download font Poppins dan tambahkan ke `assets/fonts/`

### Import Error
Jika ada import error:
1. Run `flutter pub get`
2. Restart IDE/Editor
3. Run `flutter clean` lalu `flutter pub get`

### Build Error
Jika build error:
```bash
flutter clean
flutter pub get
flutter run
```

## 📱 Test Features

### Test Flow:
1. **Login** → Masuk dengan akun demo
2. **Dashboard** → Lihat statistik & quick actions
3. **Buat Tiket** → Tap tombol + atau "Buat Tiket"
4. **Lihat Tiket** → Navigasi ke list tiket
5. **Detail Tiket** → Tap salah satu tiket
6. **Komentar** → Tulis komentar di detail tiket
7. **Filter** → Coba filter & search di list tiket
8. **Notifikasi** → Cek notifikasi di bell icon
9. **Profile** → Lihat profile & settings
10. **Dark Mode** → Toggle dark mode di profile
11. **Logout** → Keluar dari aplikasi

## 🎯 Key Features Working

✅ Authentication (Login/Register/Logout)
✅ Dashboard dengan statistik
✅ Ticket CRUD (Create, Read, Update)
✅ Comments pada ticket
✅ Filter & Search tickets
✅ Notifications dengan badge
✅ Profile & Settings
✅ Dark/Light Theme
✅ Data Dummy (6 tickets, 4 users, 8 notifications)
✅ Responsive UI
✅ Error handling
✅ Loading states

## 💡 Tips

- **Demo Data**: Data dummy sudah tersedia, tidak perlu setup database
- **Quick Login**: Tap pada akun demo di login page untuk auto-fill
- **Refresh**: Pull down untuk refresh data
- **Status Update**: Tap floating button di detail tiket untuk update status

## 🚀 Next Steps

Setelah berhasil menjalankan:

1. **Explore Code**: Buka file-file di `lib/` untuk understand structure
2. **Customize**: Ubah colors, strings di `constants.dart`
3. **Add Features**: Tambah fitur baru sesuai kebutuhan
4. **Backend Integration**: Integrasikan dengan API backend
5. **Deploy**: Build untuk release (APK/IPA)

## 📚 Documentation Lengkap

Untuk implementasi detail, lihat:
- `PANDUAN_LENGKAP.md` - Panduan lengkap implementasi
- `README.md` - Project overview & features

---

**Happy Coding! 🎉**
