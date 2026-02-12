# 🔧 Fix MissingPluginException - shared_preferences

## ✅ Solusi Final

Saya sudah update `AuthService` untuk support **Web & Mobile** dengan fallback mechanism.

### Problem:
```
MissingPluginException(No implementation found for method getAll 
on channel plugins.flutter.io/shared_preferences)
```

### Root Cause:
1. Plugin belum ter-register (perlu rebuild)
2. Atau running di **Web** (Chrome) yang perlu konfigurasi khusus

### Solution:
Saya sudah tambahkan **fallback untuk Web** menggunakan in-memory storage.

## 🔄 Cara Menjalankan

### PENTING: STOP APP DULU!

Jika app masih running, **STOP** dulu (Ctrl+C atau stop dari IDE).

### Langkah-langkah:

```bash
# 1. Clean (WAJIB!)
flutter clean

# 2. Get dependencies
flutter pub get

# 3. STOP app yang sedang running (jika ada)

# 4. Run ulang
flutter run
```

## 📱 Platform Support

### Mobile (Android/iOS):
✅ Menggunakan SharedPreferences (persistent storage)
✅ Data tersimpan di device
✅ Tetap ada setelah app ditutup

### Web (Chrome/Edge):
✅ Menggunakan in-memory storage (fallback)
✅ Data tersimpan selama browser session
✅ Hilang setelah refresh/close tab

## 🔧 Yang Sudah Diupdate

### AuthService dengan Platform Detection:

```dart
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthService {
  // Fallback untuk web
  final Map<String, dynamic> _webStorage = {};
  
  // Auto detect platform
  Future<void> init() async {
    if (kIsWeb) {
      // Web: use in-memory storage
      return;
    }
    // Mobile: use SharedPreferences
    _prefs ??= await SharedPreferences.getInstance();
  }
  
  // Helper methods yang support web & mobile
  Future<bool> _setBool(String key, bool value) async {
    if (kIsWeb) {
      _webStorage[key] = value;
      return true;
    }
    return await _prefs!.setBool(key, value);
  }
  
  // ... dst
}
```

## 🎯 Test di Platform Berbeda

### Test di Android/iOS:
```bash
# List devices
flutter devices

# Run di device
flutter run -d <device_id>

# Contoh:
flutter run -d emulator-5554
```

### Test di Web:
```bash
flutter run -d chrome
```

### Test di Windows:
```bash
flutter run -d windows
```

## ✅ Verification

Setelah run, test:

1. **Login**:
   - NIP: `198501012010011001`
   - Password: `12345`
   - Should save & navigate to home ✅

2. **Stop & Run Ulang**:
   - Stop app (Ctrl+C)
   - Run: `flutter run`
   - Should auto login ✅

3. **Logout**:
   - Tap "Profil"
   - Tap "Logout"
   - Confirm
   - Should navigate to login ✅

## 🐛 Troubleshooting

### Jika Error Masih Muncul:

#### 1. Pastikan App Sudah STOP
```bash
# Tekan Ctrl+C di terminal
# Atau stop dari IDE
# Tunggu sampai benar-benar stop
```

#### 2. Clean Lebih Dalam
```bash
flutter clean
rm -rf build/
flutter pub get
```

#### 3. Restart IDE
- Close VS Code / Android Studio
- Open lagi
- Run ulang

#### 4. Check Flutter Doctor
```bash
flutter doctor -v
```

#### 5. Upgrade Flutter
```bash
flutter upgrade
flutter pub get
```

### Jika Running di Web:

**Note**: Di web, data akan hilang setelah refresh karena menggunakan in-memory storage.

Untuk persistent storage di web, perlu tambahan:
```yaml
dependencies:
  shared_preferences_web: ^2.4.2
```

Tapi untuk development, in-memory storage sudah cukup.

## 📝 Platform Differences

| Feature | Mobile | Web |
|---------|--------|-----|
| Storage | SharedPreferences | In-Memory |
| Persistent | ✅ Yes | ❌ No (session only) |
| After Close | ✅ Data tetap | ❌ Data hilang |
| After Refresh | ✅ Data tetap | ❌ Data hilang |

## 💡 Recommendation

### Untuk Development:
- Test di **Android Emulator** atau **Real Device**
- Web hanya untuk quick test UI
- Camera & Permissions perlu real device

### Untuk Production:
- Build untuk Android/iOS
- Web bisa sebagai bonus (dengan persistent storage)

## 🚀 Next Steps

Setelah fix ini:

1. **Stop app yang sedang running**
2. **Run**: `flutter clean && flutter pub get`
3. **Run ulang**: `flutter run`
4. **Test login** → Should work! ✅

---

**Status**: ✅ Fixed with Web Fallback
**Support**: Mobile (persistent) + Web (session)
**Last Updated**: 12 Februari 2026
