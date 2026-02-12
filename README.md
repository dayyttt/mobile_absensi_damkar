# 🚒 Dashboard Kehadiran Damkar

Aplikasi Flutter untuk monitoring kehadiran dan operasional Dinas Pemadam Kebakaran (Damkar).

![Flutter](https://img.shields.io/badge/Flutter-3.38.5-blue)
![Dart](https://img.shields.io/badge/Dart-3.10.4-blue)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-green)
![Status](https://img.shields.io/badge/Status-Ready%20to%20Use-success)

## 📱 Preview

Dashboard real-time untuk monitoring:
- ✅ **250 anggota** total personel
- ✅ **7 sektor** operasional (Pusat, Utara, Selatan, Barat, Timur, Kepulauan, Bandara)
- ✅ **3 regu per sektor** (A, B, C) dengan ~12 personel per regu
- ✅ **Absensi 3x sehari**: Pagi (07:00-08:00), Malam (19:00-20:00), Pulang (sesuai shift)
- ✅ Kehadiran personel (Hadir, Izin, Sakit)
- ✅ Shift yang sedang berlangsung
- ✅ Status regu per sektor (Standby, On-Duty, Off)
- ✅ Notifikasi dan alert

## 🚀 Quick Start

```bash
cd damkar_dashboard
flutter pub get
flutter run
```

**Catatan**: Aplikasi menggunakan font custom. Untuk menjalankan tanpa font, lihat [QUICK_START.md](QUICK_START.md).

## 📚 Dokumentasi Lengkap

**Mulai dari sini**: [INDEX.md](INDEX.md) - Index lengkap semua dokumentasi

### Dokumentasi Utama

- **[INDEX.md](INDEX.md)** - 📚 Index lengkap semua dokumentasi
- **[QUICK_START.md](QUICK_START.md)** - 🚀 Panduan cepat (5 menit)
- **[COMMANDS.md](COMMANDS.md)** - 🛠️ Command cheatsheet
- **[PANDUAN_LENGKAP.md](PANDUAN_LENGKAP.md)** - 📖 Panduan detail lengkap
- **[README_ID.md](README_ID.md)** - 📄 Dokumentasi Bahasa Indonesia

### Dokumentasi Teknis

- **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** - 🏗️ Struktur project
- **[VISUAL_TREE.txt](VISUAL_TREE.txt)** - 🌳 Visual hierarchy
- **[FEATURES.md](FEATURES.md)** - ✨ Daftar fitur & roadmap
- **[FONT_SETUP.md](FONT_SETUP.md)** - 🔤 Setup font
- **[RINGKASAN_PROJECT.md](RINGKASAN_PROJECT.md)** - 📋 Ringkasan project

## ✨ Fitur

### Sudah Diimplementasi
- ✅ Dashboard real-time dengan status live
- ✅ Animasi pulse pada status operasional
- ✅ Card kehadiran dengan statistik
- ✅ Informasi shift berlangsung
- ✅ Monitoring 4 sektor operasional
- ✅ Detail status regu (Standby, On-Duty, Off)
- ✅ Bottom navigation (Beranda, Riwayat, Jadwal, Profil)
- ✅ Floating action button untuk alert
- ✅ Notifikasi dengan badge
- ✅ Responsive design

### Roadmap
- ⏳ Integrasi backend API
- ⏳ State management (Provider/Bloc)
- ⏳ Halaman Riwayat, Jadwal, Profil
- ⏳ Fitur absensi (QR Code/GPS)
- ⏳ Push notification
- ⏳ Export laporan

## 🏗️ Struktur Project

```
lib/
├── main.dart                      # Entry point
├── models/
│   └── attendance_model.dart     # Data models (AttendanceData, SectorData, ReguStatus)
├── data/
│   └── dummy_data.dart           # Dummy data (250 personel, 7 sektor, 3 regu)
├── screens/
│   └── home_screen.dart          # Dashboard utama
└── widgets/
    ├── header_widget.dart        # Header + notifikasi
    ├── attendance_card.dart      # Card kehadiran
    ├── shift_card.dart           # Card shift + button absen
    └── sector_monitoring.dart    # Monitoring 7 sektor
```

## 📊 Kasus Absensi

Sistem ini dirancang untuk kasus:
- **250 anggota** Damkar
- **7 sektor** operasional
- **3 regu per sektor** (A, B, C)
- **Absensi 3x sehari**: Pagi, Malam, Pulang

Detail lengkap: [KASUS_ABSENSI.md](KASUS_ABSENSI.md)

## 🎨 Design System

### Colors
- Primary: `#DC2626` (Merah Damkar)
- Background: `#F9FAFB`
- Success: `#059669`
- Warning: `#F97316`

### Font
- Public Sans (Regular, Bold, ExtraBold)
- Fallback: System default

## 🛠️ Tech Stack

- **Framework**: Flutter 3.38.5
- **Language**: Dart 3.10.4
- **UI**: Material Design 3
- **Platform**: Android, iOS, Web, Windows, macOS, Linux

## 📦 Installation

### Prerequisites
- Flutter SDK 3.38.5+
- Dart 3.10.4+
- Android Studio / VS Code
- Emulator atau device fisik

### Setup

1. Clone atau download project
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run aplikasi:
   ```bash
   flutter run
   ```

Untuk instruksi lengkap, lihat [PANDUAN_LENGKAP.md](PANDUAN_LENGKAP.md).

## 🧪 Testing

```bash
# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
flutter format lib/
```

## 📦 Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🐛 Troubleshooting

Lihat bagian troubleshooting di:
- [PANDUAN_LENGKAP.md](PANDUAN_LENGKAP.md)
- [COMMANDS.md](COMMANDS.md)

## 📝 Catatan

- Semua data saat ini adalah **static/dummy**
- Belum terintegrasi dengan backend
- Siap untuk integrasi API dan state management

## 🤝 Contributing

Untuk mengembangkan aplikasi ini:
1. Fork repository
2. Buat branch baru
3. Commit changes
4. Push ke branch
5. Buat Pull Request

## 📄 License

Project ini dibuat untuk keperluan pembelajaran dan pengembangan.

## 📞 Support

Jika ada pertanyaan:
- Baca dokumentasi di [INDEX.md](INDEX.md)
- Check troubleshooting guide
- Buka issue di repository

## 🎓 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design](https://m3.material.io/)

---

**Dibuat dengan** ❤️ **menggunakan Flutter**

**Status**: ✅ Ready to Use | **Version**: 1.0.0 | **Last Updated**: 12 Februari 2026
