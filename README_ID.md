# Dashboard Kehadiran Damkar

Aplikasi Flutter untuk monitoring kehadiran dan operasional Dinas Pemadam Kebakaran (Damkar).

## Fitur

- Dashboard real-time dengan status operasional live
- Monitoring kehadiran personel
- Informasi shift yang sedang berlangsung
- Monitoring sektor-sektor operasional
- Notifikasi dan alert
- Navigasi bottom bar (Beranda, Riwayat, Jadwal, Profil)

## Struktur Project

```
lib/
├── main.dart                          # Entry point aplikasi
├── screens/
│   └── home_screen.dart              # Halaman utama dashboard
└── widgets/
    ├── header_widget.dart            # Header dengan status live
    ├── attendance_card.dart          # Card kehadiran personel
    ├── shift_card.dart               # Card informasi shift
    └── sector_monitoring.dart        # Monitoring sektor operasional
```

## Cara Menjalankan

1. Pastikan Flutter sudah terinstall di sistem Anda
2. Clone atau download project ini
3. Masuk ke direktori project:
   ```bash
   cd damkar_dashboard
   ```

4. Install dependencies:
   ```bash
   flutter pub get
   ```

5. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Catatan Font

Project ini menggunakan font Public Sans. Jika Anda ingin menggunakan font ini:

1. Download font Public Sans dari [Google Fonts](https://fonts.google.com/specimen/Public+Sans)
2. Buat folder `fonts` di root project
3. Tambahkan file font:
   - PublicSans-Regular.ttf
   - PublicSans-Bold.ttf
   - PublicSans-ExtraBold.ttf

Atau Anda bisa menggunakan font default Flutter dengan menghapus konfigurasi font di `pubspec.yaml` dan `main.dart`.

## Teknologi

- Flutter SDK 3.38.5
- Dart 3.10.4
- Material Design 3

## Pengembangan Selanjutnya

- [ ] Integrasi dengan backend API
- [ ] Implementasi halaman Riwayat
- [ ] Implementasi halaman Jadwal
- [ ] Implementasi halaman Profil
- [ ] Fitur absensi dengan QR Code atau GPS
- [ ] Push notification untuk alert
- [ ] Filter dan pencarian data
- [ ] Export laporan kehadiran

## Lisensi

Project ini dibuat untuk keperluan pembelajaran dan pengembangan.
