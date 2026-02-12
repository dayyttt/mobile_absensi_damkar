# Setup Font Public Sans (Opsional)

Aplikasi ini dirancang menggunakan font Public Sans. Namun, aplikasi tetap bisa berjalan tanpa font ini dengan menggunakan font default Flutter.

## Opsi 1: Menggunakan Font Default Flutter (Tercepat)

Jika Anda ingin langsung menjalankan aplikasi tanpa setup font:

1. Buka file `lib/main.dart`
2. Hapus atau comment baris ini:
   ```dart
   fontFamily: 'PublicSans',
   ```

3. Buka file `pubspec.yaml`
4. Hapus atau comment bagian fonts:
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

## Opsi 2: Install Font Public Sans (Untuk tampilan optimal)

### Langkah 1: Download Font

1. Kunjungi [Google Fonts - Public Sans](https://fonts.google.com/specimen/Public+Sans)
2. Klik tombol "Download family"
3. Extract file ZIP yang didownload

### Langkah 2: Copy Font ke Project

1. Buat folder `fonts` di root project (sejajar dengan folder `lib`)
   ```
   damkar_dashboard/
   ├── fonts/          <- Buat folder ini
   ├── lib/
   ├── pubspec.yaml
   └── ...
   ```

2. Copy file-file berikut dari hasil extract ke folder `fonts`:
   - `PublicSans-Regular.ttf` (dari folder static/PublicSans-Regular.ttf)
   - `PublicSans-Bold.ttf` (dari folder static/PublicSans-Bold.ttf)
   - `PublicSans-ExtraBold.ttf` (dari folder static/PublicSans-ExtraBold.ttf)

### Langkah 3: Jalankan Flutter Pub Get

```bash
flutter pub get
```

### Langkah 4: Restart Aplikasi

Jika aplikasi sudah berjalan, stop dan jalankan ulang:

```bash
flutter run
```

## Opsi 3: Menggunakan Google Fonts Package (Alternatif)

Anda juga bisa menggunakan package `google_fonts` untuk load font secara online:

1. Tambahkan dependency di `pubspec.yaml`:
   ```yaml
   dependencies:
     google_fonts: ^6.1.0
   ```

2. Update `lib/main.dart`:
   ```dart
   import 'package:google_fonts/google_fonts.dart';
   
   // Di dalam ThemeData:
   textTheme: GoogleFonts.publicSansTextTheme(),
   ```

3. Hapus konfigurasi fonts di `pubspec.yaml`

## Troubleshooting

### Error: "Unable to load asset"
- Pastikan folder `fonts` berada di root project (sejajar dengan `lib`)
- Pastikan nama file font sesuai dengan yang ada di `pubspec.yaml`
- Jalankan `flutter clean` kemudian `flutter pub get`

### Font tidak berubah
- Restart aplikasi (hot reload tidak cukup untuk perubahan font)
- Pastikan tidak ada typo di nama font family

## Rekomendasi

Untuk development cepat, gunakan Opsi 1 (font default).
Untuk tampilan yang sesuai dengan desain, gunakan Opsi 2 atau 3.
