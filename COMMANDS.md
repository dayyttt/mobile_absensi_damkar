# 🚀 Command Cheatsheet - Damkar Dashboard

## 📦 Setup & Installation

```bash
# Masuk ke direktori project
cd damkar_dashboard

# Install dependencies
flutter pub get

# Clean build (jika ada masalah)
flutter clean
flutter pub get
```

## 🏃 Running Application

```bash
# Run di device/emulator yang tersedia
flutter run

# Run di device spesifik
flutter run -d <device_id>

# Run dengan hot reload
flutter run --hot

# Run dalam mode release
flutter run --release

# Run dalam mode profile (untuk performance testing)
flutter run --profile
```

## 📱 Device Management

```bash
# Lihat daftar device yang tersedia
flutter devices

# Lihat emulator yang tersedia
flutter emulators

# Jalankan emulator
flutter emulators --launch <emulator_id>
```

## 🔍 Code Quality

```bash
# Analyze code
flutter analyze

# Format code
flutter format lib/

# Format specific file
flutter format lib/main.dart
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage

# View coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html
```

## 🏗️ Build Commands

### Android

```bash
# Build APK (debug)
flutter build apk

# Build APK (release)
flutter build apk --release

# Build App Bundle (untuk Play Store)
flutter build appbundle --release

# Build APK split per ABI
flutter build apk --split-per-abi
```

### iOS

```bash
# Build iOS (release)
flutter build ios --release

# Build iOS (debug)
flutter build ios --debug

# Build IPA
flutter build ipa
```

### Web

```bash
# Build web
flutter build web

# Build web dengan renderer tertentu
flutter build web --web-renderer html
flutter build web --web-renderer canvaskit
```

### Desktop

```bash
# Build Windows
flutter build windows

# Build macOS
flutter build macos

# Build Linux
flutter build linux
```

## 🔧 Maintenance

```bash
# Update Flutter
flutter upgrade

# Check Flutter version
flutter --version

# Check for outdated packages
flutter pub outdated

# Update packages
flutter pub upgrade

# Get specific package version
flutter pub add package_name:^version
```

## 🐛 Debugging

```bash
# Run dengan verbose logging
flutter run -v

# Run dengan debug mode
flutter run --debug

# Attach debugger ke running app
flutter attach

# Screenshot dari running app
flutter screenshot
```

## 📊 Performance

```bash
# Run performance overlay
flutter run --profile

# Analyze app size
flutter build apk --analyze-size
flutter build appbundle --analyze-size

# Check performance
flutter run --profile --trace-startup
```

## 🧹 Cleanup

```bash
# Clean build artifacts
flutter clean

# Remove pub cache
flutter pub cache clean

# Repair pub cache
flutter pub cache repair
```

## 📝 Code Generation (Future)

```bash
# Generate code (jika pakai build_runner)
flutter pub run build_runner build

# Watch for changes
flutter pub run build_runner watch

# Clean generated files
flutter pub run build_runner clean
```

## 🔐 Signing (Android)

```bash
# Generate keystore
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# Build signed APK
flutter build apk --release
```

## 📱 Specific Device Commands

```bash
# Run di Chrome
flutter run -d chrome

# Run di Edge
flutter run -d edge

# Run di Android
flutter run -d android

# Run di iOS
flutter run -d ios

# Run di Windows
flutter run -d windows

# Run di macOS
flutter run -d macos

# Run di Linux
flutter run -d linux
```

## 🎨 Assets & Resources

```bash
# Generate app icons (dengan flutter_launcher_icons)
flutter pub run flutter_launcher_icons:main

# Generate splash screen (dengan flutter_native_splash)
flutter pub run flutter_native_splash:create
```

## 📦 Package Management

```bash
# Add package
flutter pub add package_name

# Add dev dependency
flutter pub add --dev package_name

# Remove package
flutter pub remove package_name

# List dependencies
flutter pub deps

# Show dependency tree
flutter pub deps --tree
```

## 🌐 Localization (Future)

```bash
# Generate localization files
flutter gen-l10n
```

## 🔄 Hot Reload & Restart

Saat aplikasi running:

```
r  → Hot reload (reload code tanpa restart)
R  → Hot restart (restart aplikasi)
h  → Help (lihat command lain)
q  → Quit (keluar dari aplikasi)
d  → Detach (lepas debugger)
c  → Clear screen
p  → Toggle performance overlay
P  → Toggle platform (Android/iOS)
o  → Toggle platform brightness (light/dark)
z  → Toggle elevation
```

## 🎯 Quick Commands untuk Project Ini

```bash
# Setup awal
cd damkar_dashboard
flutter pub get

# Run aplikasi
flutter run

# Jika ada error, clean dulu
flutter clean
flutter pub get
flutter run

# Check code quality
flutter analyze

# Format code
flutter format lib/

# Build APK untuk testing
flutter build apk --debug

# Build APK untuk production
flutter build apk --release
```

## 💡 Tips

1. **Hot Reload**: Gunakan `r` untuk reload cepat saat development
2. **Clean Build**: Jika ada error aneh, coba `flutter clean` dulu
3. **Device Selection**: Gunakan `flutter devices` untuk lihat device yang tersedia
4. **Performance**: Gunakan `--profile` mode untuk test performance
5. **Release Build**: Selalu test dengan `--release` sebelum publish

## 🆘 Troubleshooting Commands

```bash
# Jika ada masalah dengan pub
flutter pub cache repair

# Jika ada masalah dengan build
flutter clean
rm -rf build/
flutter pub get

# Jika ada masalah dengan iOS
cd ios
pod install
cd ..

# Jika ada masalah dengan Android
cd android
./gradlew clean
cd ..

# Check Flutter doctor
flutter doctor
flutter doctor -v
```

## 📚 Documentation Commands

```bash
# Open Flutter documentation
flutter --help

# Open specific command help
flutter run --help
flutter build --help
flutter test --help

# Open API documentation
flutter pub global activate dhttpd
dhttpd --path doc/api
```

---

**Pro Tip**: Simpan file ini sebagai referensi cepat saat development! 🚀
