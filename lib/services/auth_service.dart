import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = 'http://192.168.0.163:8000/api';
  
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserData = 'user_data';
  static const String _keyToken = 'auth_token';
  static const String _keyLoginTime = 'login_time';

  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  SharedPreferences? _prefs;
  
  // Fallback untuk web (in-memory storage)
  final Map<String, dynamic> _webStorage = {};

  // Initialize shared preferences
  Future<void> init() async {
    if (kIsWeb) {
      // Web: use in-memory storage
      return;
    }
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Helper untuk get/set data (support web & mobile)
  Future<bool> _setBool(String key, bool value) async {
    if (kIsWeb) {
      _webStorage[key] = value;
      return true;
    }
    return await _prefs!.setBool(key, value);
  }

  Future<bool> _setString(String key, String value) async {
    if (kIsWeb) {
      _webStorage[key] = value;
      return true;
    }
    return await _prefs!.setString(key, value);
  }

  Future<bool> _setInt(String key, int value) async {
    if (kIsWeb) {
      _webStorage[key] = value;
      return true;
    }
    return await _prefs!.setInt(key, value);
  }

  bool _getBool(String key, {bool defaultValue = false}) {
    if (kIsWeb) {
      return _webStorage[key] as bool? ?? defaultValue;
    }
    return _prefs!.getBool(key) ?? defaultValue;
  }

  String? _getString(String key) {
    if (kIsWeb) {
      return _webStorage[key] as String?;
    }
    return _prefs!.getString(key);
  }

  int _getInt(String key, {int defaultValue = 0}) {
    if (kIsWeb) {
      return _webStorage[key] as int? ?? defaultValue;
    }
    return _prefs!.getInt(key) ?? defaultValue;
  }

  Future<bool> _remove(String key) async {
    if (kIsWeb) {
      _webStorage.remove(key);
      return true;
    }
    return await _prefs!.remove(key);
  }

  // Login - call API
  Future<Map<String, dynamic>> login({
    required String nip,
    required String password,
  }) async {
    await init();
    
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'nip': nip,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        // Save token and user data
        final token = data['data']['token'];
        final userData = data['data']['user'];
        final loginTime = DateTime.now().millisecondsSinceEpoch;
        
        await _setBool(_keyIsLoggedIn, true);
        await _setString(_keyUserData, jsonEncode(userData));
        await _setString(_keyToken, token);
        await _setInt(_keyLoginTime, loginTime);
        
        return {
          'success': true,
          'message': data['message'],
          'user': userData,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Login gagal',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Koneksi ke server gagal: $e',
      };
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    await init();
    
    final isLoggedIn = _getBool(_keyIsLoggedIn);
    
    if (!isLoggedIn) return false;
    
    // Check if token expired (7 days)
    final loginTime = _getInt(_keyLoginTime);
    final now = DateTime.now().millisecondsSinceEpoch;
    final daysPassed = (now - loginTime) / (1000 * 60 * 60 * 24);
    
    if (daysPassed > 7) {
      // Token expired, logout
      await logout();
      return false;
    }
    
    return true;
  }

  // Get saved user data
  Future<Map<String, dynamic>?> getUserData() async {
    await init();
    
    final userDataString = _getString(_keyUserData);
    if (userDataString == null) return null;
    
    try {
      return jsonDecode(userDataString);
    } catch (e) {
      return null;
    }
  }

  // Get token
  Future<String?> getToken() async {
    await init();
    return _getString(_keyToken);
  }

  // Logout - call API and clear local data
  Future<void> logout() async {
    await init();
    
    try {
      final token = await getToken();
      if (token != null) {
        await http.post(
          Uri.parse('$baseUrl/logout'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
      }
    } catch (e) {
      // Ignore error, just clear local data
    }
    
    await _remove(_keyIsLoggedIn);
    await _remove(_keyUserData);
    await _remove(_keyToken);
    await _remove(_keyLoginTime);
  }

  // Update user data (jika ada perubahan)
  Future<bool> updateUserData(Map<String, dynamic> userData) async {
    await init();
    
    try {
      await _setString(_keyUserData, jsonEncode(userData));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Removed: _generateToken (now from API)

  // Get login duration in days
  Future<int> getLoginDuration() async {
    await init();
    
    final loginTime = _getInt(_keyLoginTime);
    final now = DateTime.now().millisecondsSinceEpoch;
    final daysPassed = (now - loginTime) / (1000 * 60 * 60 * 24);
    
    return daysPassed.floor();
  }

  // Check if token will expire soon (< 1 day)
  Future<bool> willExpireSoon() async {
    final duration = await getLoginDuration();
    return duration >= 6; // 6 days or more
  }
}
