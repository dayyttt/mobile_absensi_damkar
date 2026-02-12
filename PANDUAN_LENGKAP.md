# Panduan Lengkap - Dashboard Kehadiran Damkar

## 📱 Tentang Aplikasi

Aplikasi mobile untuk monitoring kehadiran dan operasional Dinas Pemadam Kebakaran (Damkar) yang dibangun dengan Flutter. Aplikasi ini merupakan konversi dari desain HTML ke Flutter dengan tampilan modern dan responsif.

## ✨ Fitur Utama

1. **Dashboard Real-time**
   - Status operasional live dengan animasi
   - Monitoring kehadiran personel
   - Statistik hadir dan izin/sakit
   - Update waktu real-time

2. **Informasi Shift**
   - Shift yang sedang berlangsung
   - Nama regu dan jam kerja
   - Tombol absen pulang

3. **Monitoring Sektor**
   - Daftar sektor operasional
   - Status kehadiran per sektor
   - Detail regu (A, B, C) per sektor
   - Status: Standby, On-Duty, Off

4. **Navigasi**
   - Bottom navigation: Beranda, Riwayat, Jadwal, Profil
   - Floating action button untuk alert
   - Header dengan notifikasi

## 🚀 Cara Memulai

### Prasyarat

- Flutter SDK 3.38.5 atau lebih baru
- Dart 3.10.4 atau lebih baru
- Android Studio / VS Code
- Emulator atau device fisik

### Instalasi

1. **Clone atau Download Project**
   ```bash
   cd damkar_dashboard
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Font (Opsional)**
   
   **Opsi A: Tanpa Font Custom (Tercepat)**
   - Buka `lib/main.dart`
   - Comment baris: `fontFamily: 'PublicSans',`
   - Buka `pubspec.yaml`
   - Comment bagian `fonts:`
   
   **Opsi B: Dengan Font Custom**
   - Download Public Sans dari Google Fonts
   - Copy file .ttf ke folder `fonts/`
   - File yang dibutuhkan:
     - PublicSans-Regular.ttf
     - PublicSans-Bold.ttf
     - PublicSans-ExtraBold.ttf

4. **Jalankan Aplikasi**
   ```bash
   flutter run
   ```

## 📂 Struktur Project

```
lib/
├── main.dart                    # Entry point
├── screens/
│   └── home_screen.dart        # Dashboard utama
└── widgets/
    ├── header_widget.dart      # Header + notifikasi
    ├── attendance_card.dart    # Card kehadiran
    ├── shift_card.dart         # Card shift
    └── sector_monitoring.dart  # Monitoring sektor
```

## 🎨 Desain & UI

### Color Scheme
- Primary: #DC2626 (Merah Damkar)
- Background: #F9FAFB (Abu-abu terang)
- Text: #111827 (Hitam)
- Success: #059669 (Hijau)
- Warning: #F97316 (Orange)

### Typography
- Font: Public Sans (atau system default)
- Sizes: 9px - 36px
- Weights: Regular, Bold, ExtraBold

### Components
- Rounded corners (8px - 12px)
- Subtle shadows
- Border 1px (#E5E7EB)
- Spacing: 4px, 8px, 12px, 16px, 20px, 24px

## 🔧 Kustomisasi

### Mengubah Warna

Edit file `lib/main.dart`:

```dart
theme: ThemeData(
  primaryColor: const Color(0xFFDC2626), // Ubah warna primary
  scaffoldBackgroundColor: const Color(0xFFF9FAFB), // Ubah background
  // ...
),
```

### Mengubah Data

Edit file widget yang sesuai:

- **Kehadiran**: `lib/widgets/attendance_card.dart`
- **Shift**: `lib/widgets/shift_card.dart`
- **Sektor**: `lib/widgets/sector_monitoring.dart`

### Menambah Halaman Baru

1. Buat file di `lib/screens/nama_halaman.dart`
2. Import di `home_screen.dart`
3. Tambahkan routing di bottom navigation

## 📱 Testing

### Run Tests
```bash
flutter test
```

### Analyze Code
```bash
flutter analyze
```

### Check Performance
```bash
flutter run --profile
```

## 📦 Build Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🔄 Integrasi Backend (Roadmap)

Untuk mengintegrasikan dengan backend:

1. **Tambah HTTP Package**
   ```yaml
   dependencies:
     http: ^1.1.0
   ```

2. **Buat Service Layer**
   ```dart
   // lib/services/api_service.dart
   class ApiService {
     Future<AttendanceData> getAttendance() async {
       // API call
     }
   }
   ```

3. **Implementasi State Management**
   - Provider
   - Bloc
   - Riverpod
   - GetX

4. **Update Widget dengan Data Real**
   ```dart
   FutureBuilder(
     future: apiService.getAttendance(),
     builder: (context, snapshot) {
       // Render data
     },
   )
   ```

## 🐛 Troubleshooting

### Error: "Unable to load asset"
**Solusi**: 
- Pastikan folder `fonts` ada di root project
- Jalankan `flutter clean` dan `flutter pub get`
- Atau comment konfigurasi font

### Hot Reload Tidak Bekerja
**Solusi**:
- Restart aplikasi (R di terminal)
- Atau hot restart (Shift + R)

### Build Error
**Solusi**:
```bash
flutter clean
flutter pub get
flutter run
```

### Font Tidak Muncul
**Solusi**:
- Restart aplikasi (hot reload tidak cukup)
- Cek nama file font di `pubspec.yaml`
- Atau gunakan font default

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design](https://m3.material.io/)
- [Google Fonts](https://fonts.google.com/)

## 🤝 Kontribusi

Untuk mengembangkan aplikasi ini:

1. Fork repository
2. Buat branch baru (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📝 Lisensi

Project ini dibuat untuk keperluan pembelajaran dan pengembangan.

## 📞 Support

Jika ada pertanyaan atau masalah:
- Buka issue di repository
- Atau hubungi developer

---

**Selamat Mengembangkan! 🚀**
