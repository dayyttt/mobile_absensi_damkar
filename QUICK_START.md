# Quick Start - Damkar Dashboard

## Cara Tercepat Menjalankan Aplikasi

Karena aplikasi ini menggunakan font custom (Public Sans) yang belum terinstall, ikuti langkah berikut untuk menjalankan aplikasi dengan cepat:

### Opsi 1: Jalankan Tanpa Font Custom (Tercepat)

1. Buka file `lib/main.dart`
2. Hapus atau comment baris `fontFamily: 'PublicSans',` (baris 16):

```dart
theme: ThemeData(
  primaryColor: const Color(0xFFDC2626),
  scaffoldBackgroundColor: const Color(0xFFF9FAFB),
  // fontFamily: 'PublicSans',  // <- Comment baris ini
  colorScheme: ColorScheme.fromSeed(
```

3. Buka file `pubspec.yaml`
4. Comment atau hapus bagian fonts (baris 89-95):

```yaml
# fonts:
#   - family: PublicSans
#     fonts:
#       - asset: fonts/PublicSans-Regular.ttf
#       - asset: fonts/PublicSans-Bold.ttf
#         weight: 700
#       - asset: fonts/PublicSans-ExtraBold.ttf
#         weight: 800
```

5. Jalankan:
```bash
cd damkar_dashboard
flutter pub get
flutter run
```

### Opsi 2: Install Font (Untuk Tampilan Optimal)

Lihat file `FONT_SETUP.md` untuk instruksi lengkap.

## Fitur yang Sudah Diimplementasi

✅ Dashboard dengan status live operasional  
✅ Card kehadiran personel (Total, Hadir, Izin/Sakit)  
✅ Informasi shift yang sedang berlangsung  
✅ Monitoring sektor dengan detail regu  
✅ Bottom navigation bar  
✅ Floating action button untuk alert  
✅ Header dengan notifikasi dan profile  
✅ Animasi pulse pada status live  

## Screenshot Preview

Aplikasi ini adalah konversi dari HTML ke Flutter dengan tampilan:
- Dashboard real-time monitoring
- Card statistik kehadiran
- Monitoring sektor operasional
- Bottom navigation (Beranda, Riwayat, Jadwal, Profil)

## Catatan

- Aplikasi ini adalah tampilan UI saja (belum terintegrasi dengan backend)
- Data yang ditampilkan adalah data dummy/static
- Untuk integrasi backend, Anda perlu menambahkan state management (Provider, Bloc, dll)
