# 🔐 Persistent Login - Auto Login

## ✅ Fitur yang Ditambahkan

### 1. **Simpan Token/Session**
- Token disimpan di local storage (SharedPreferences)
- User tidak perlu login ulang setiap buka app
- Token expired setelah 7 hari

### 2. **Splash Screen**
- Check login status saat app dibuka
- Auto navigate ke home jika sudah login
- Navigate ke login jika belum/expired

### 3. **Logout**
- Hapus semua data login
- Navigate ke login screen
- Confirmation dialog

## 🔄 Flow Aplikasi

### First Time (Belum Login)
```
App Start
  ↓
Splash Screen (2 detik)
  ↓
Check login status → Not logged in
  ↓
Navigate to Login Screen
  ↓
User input NIP + Password
  ↓
Login success → Save token & user data
  ↓
Navigate to Home Screen
```

### Next Time (Sudah Login)
```
App Start
  ↓
Splash Screen (2 detik)
  ↓
Check login status → Logged in
  ↓
Check token expiry → Valid (< 7 days)
  ↓
Get saved user data
  ↓
Navigate to Home Screen (Auto login!)
```

### Token Expired
```
App Start
  ↓
Splash Screen
  ↓
Check login status → Logged in
  ↓
Check token expiry → Expired (> 7 days)
  ↓
Auto logout → Clear data
  ↓
Navigate to Login Screen
```

### Logout Manual
```
User tap "Profil" di bottom nav
  ↓
Show profile bottom sheet
  ↓
User tap "Logout"
  ↓
Show confirmation dialog
  ↓
User confirm
  ↓
Clear all login data
  ↓
Navigate to Login Screen
```

## 📦 Data yang Disimpan

### SharedPreferences Keys:
```dart
'is_logged_in'  → bool (true/false)
'user_data'     → JSON string (nama, sektor, regu, jabatan)
'auth_token'    → string (token_NIP_timestamp)
'login_time'    → int (milliseconds since epoch)
```

### User Data Structure:
```json
{
  "nama": "Budi Santoso",
  "sektor": "Sektor Pusat",
  "regu": "A",
  "jabatan": "Anggota"
}
```

### Token Format:
```
token_198501012010011001_1707753600000
```

## 🔐 Security Features

### 1. Token Expiry
- Token valid selama **7 hari**
- Auto logout jika expired
- User harus login ulang

### 2. Password Not Saved
- Password **TIDAK** disimpan di local
- Hanya token yang disimpan
- Lebih aman

### 3. Auto Logout on Expiry
- Check expiry setiap app start
- Auto clear data jika expired
- Prevent unauthorized access

## 🎨 UI Components

### 1. Splash Screen
**Design**:
- Background merah (#DC2626)
- Logo putih dengan shadow
- Title "Absensi Damkar"
- Subtitle "Dinas Pemadam Kebakaran Merangin Jakarta"
- Loading indicator

**Duration**: 2 detik

### 2. Profile Bottom Sheet
**Content**:
- Avatar dengan initial nama
- Nama lengkap
- Sektor & Regu
- Badge jabatan
- Button "Logout" (merah)
- Button "Batal"

**Interaction**:
- Tap "Profil" di bottom nav → Show sheet
- Tap "Logout" → Show confirmation
- Swipe down → Close sheet

### 3. Logout Confirmation
**Dialog**:
- Title: "Logout"
- Message: "Apakah Anda yakin ingin keluar?"
- Actions: "Batal" | "Logout"

## 📂 File Structure

```
lib/
├── services/
│   └── auth_service.dart          # Handle auth & storage
├── screens/
│   ├── splash_screen.dart         # Check login status
│   ├── login_screen.dart          # Login & save token
│   └── home_screen.dart           # Show profile & logout
└── main.dart                      # Start with splash
```

## 🔧 AuthService Methods

### Core Methods:
```dart
// Login & save data
Future<bool> login({
  required String nip,
  required String password,
  required Map<String, String> userData,
})

// Check if logged in & token valid
Future<bool> isLoggedIn()

// Get saved user data
Future<Map<String, String>?> getUserData()

// Get token
Future<String?> getToken()

// Logout & clear data
Future<void> logout()

// Update user data
Future<bool> updateUserData(Map<String, String> userData)

// Get login duration in days
Future<int> getLoginDuration()

// Check if token will expire soon
Future<bool> willExpireSoon()
```

## 💡 Usage Examples

### Check Login Status:
```dart
final authService = AuthService();
final isLoggedIn = await authService.isLoggedIn();

if (isLoggedIn) {
  // Navigate to home
} else {
  // Navigate to login
}
```

### Login & Save:
```dart
final success = await authService.login(
  nip: '198501012010011001',
  password: '12345',
  userData: {
    'nama': 'Budi Santoso',
    'sektor': 'Sektor Pusat',
    'regu': 'A',
    'jabatan': 'Anggota',
  },
);
```

### Get User Data:
```dart
final userData = await authService.getUserData();
print(userData['nama']); // Budi Santoso
```

### Logout:
```dart
await authService.logout();
// Navigate to login
```

## 🚀 Benefits

### For Users:
✅ Tidak perlu login setiap buka app
✅ Seamless experience
✅ Auto logout untuk keamanan
✅ Quick access

### For Organization:
✅ Better user experience
✅ Secure with token expiry
✅ Audit trail (login time)
✅ Easy to implement

## 🔄 Token Refresh (Future)

Untuk production, bisa tambahkan:

### 1. Refresh Token
```dart
// Token expired → Request new token
Future<bool> refreshToken() async {
  final oldToken = await getToken();
  // Call API to refresh
  final newToken = await api.refreshToken(oldToken);
  // Save new token
  await saveToken(newToken);
}
```

### 2. Auto Refresh
```dart
// Check expiry & auto refresh
if (await willExpireSoon()) {
  await refreshToken();
}
```

### 3. Background Refresh
```dart
// Refresh token in background
Timer.periodic(Duration(hours: 24), (timer) {
  refreshToken();
});
```

## 📝 Notes

### Current Implementation:
- ✅ Token saved locally
- ✅ Auto login on app start
- ✅ Token expiry (7 days)
- ✅ Auto logout on expiry
- ✅ Manual logout
- ✅ Confirmation dialog

### Future Enhancements:
- [ ] Biometric login (fingerprint/face)
- [ ] Remember me checkbox
- [ ] Multiple device support
- [ ] Token refresh from backend
- [ ] Session management
- [ ] Device tracking

## 🔐 Security Best Practices

### Do's:
✅ Use token expiry
✅ Don't save password
✅ Clear data on logout
✅ Validate token on backend
✅ Use HTTPS for API calls

### Don'ts:
❌ Don't save password in plain text
❌ Don't use long expiry (> 30 days)
❌ Don't skip token validation
❌ Don't expose token in logs
❌ Don't share token between users

---

**Status**: ✅ Persistent Login Complete
**Token Expiry**: 7 days
**Storage**: SharedPreferences (Local)
**Last Updated**: 12 Februari 2026
