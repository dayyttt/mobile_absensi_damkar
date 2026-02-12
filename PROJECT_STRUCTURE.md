# Struktur Project Damkar Dashboard

## Overview
Aplikasi Flutter untuk monitoring kehadiran dan operasional Dinas Pemadam Kebakaran.

## Struktur Folder

```
damkar_dashboard/
├── lib/
│   ├── main.dart                      # Entry point aplikasi
│   ├── screens/
│   │   └── home_screen.dart          # Halaman dashboard utama
│   └── widgets/
│       ├── header_widget.dart        # Header dengan status live & notifikasi
│       ├── attendance_card.dart      # Card statistik kehadiran
│       ├── shift_card.dart           # Card informasi shift berlangsung
│       └── sector_monitoring.dart    # Widget monitoring sektor
│
├── fonts/                             # Folder untuk font custom (opsional)
│   └── README.md                     # Instruksi font
│
├── test/
│   └── widget_test.dart              # Unit test
│
├── pubspec.yaml                       # Dependencies & assets
├── README_ID.md                       # Dokumentasi utama (Bahasa Indonesia)
├── QUICK_START.md                     # Panduan cepat memulai
├── FONT_SETUP.md                      # Panduan setup font
└── PROJECT_STRUCTURE.md              # File ini
```

## Komponen Utama

### 1. main.dart
- Setup aplikasi Flutter
- Konfigurasi theme (warna, font)
- Entry point ke HomeScreen

### 2. screens/home_screen.dart
- Layout utama dashboard
- Bottom navigation bar (4 menu)
- Floating action button untuk alert
- Container untuk semua widget

### 3. widgets/header_widget.dart
- Judul "Dashboard"
- Status "LIVE OPERASIONAL" dengan animasi pulse
- Icon notifikasi dengan badge
- Avatar profile user

### 4. widgets/attendance_card.dart
- Total personel
- Badge session (Pagi/Siang/Malam)
- Statistik hadir (jumlah & persentase)
- Statistik izin/sakit (jumlah & persentase)
- Timestamp update terakhir

### 5. widgets/shift_card.dart
- Icon schedule
- Informasi shift yang sedang berlangsung
- Nama regu dan jam kerja
- Button "Absen Pulang"

### 6. widgets/sector_monitoring.dart
- Header "Monitoring Sektor" dengan button "Lihat Semua"
- SectorCard (detail):
  - Icon sektor
  - Nama sektor & lokasi
  - Persentase kehadiran
  - Status (Lengkap/Ada Izin)
  - Badge status 3 regu (A, B, C)
- Compact sector card untuk sektor lainnya

## Color Palette

```dart
Primary Red:     #DC2626
Brand Red:       #EF4444
Background:      #F9FAFB
Text Main:       #111827
Text Muted:      #4B5563
Border Light:    #E5E7EB
Green Success:   #059669
Orange Warning:  #F97316
```

## Font

- Font Family: Public Sans
- Weights: Regular (400), Bold (700), ExtraBold (800)
- Fallback: System default font

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

## Fitur yang Bisa Dikembangkan

1. **Backend Integration**
   - API untuk fetch data real-time
   - WebSocket untuk live updates
   - Authentication & authorization

2. **State Management**
   - Provider / Riverpod
   - Bloc / Cubit
   - GetX

3. **Halaman Tambahan**
   - Riwayat kehadiran
   - Jadwal shift
   - Profile user
   - Detail sektor
   - Laporan

4. **Fitur Tambahan**
   - Push notification
   - Absensi dengan QR Code / GPS
   - Export data ke PDF/Excel
   - Filter & search
   - Dark mode
   - Multi-language

## Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage

# Analyze code
flutter analyze
```

## Build

```bash
# Build APK (Android)
flutter build apk --release

# Build App Bundle (Android)
flutter build appbundle --release

# Build iOS
flutter build ios --release
```

## Catatan Pengembangan

- Semua data saat ini adalah static/dummy
- UI sudah responsive untuk berbagai ukuran layar
- Menggunakan Material Design 3
- Support Android & iOS
- Minimal SDK: Flutter 3.38.5, Dart 3.10.4
