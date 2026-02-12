import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  
  final isLoading = false.obs;
  final isLoggedIn = false.obs;
  final userData = Rx<Map<String, dynamic>?>(null);
  
  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }
  
  Future<void> checkLoginStatus() async {
    isLoggedIn.value = await _authService.isLoggedIn();
    if (isLoggedIn.value) {
      userData.value = await _authService.getUserData();
      print('DEBUG: userData loaded: ${userData.value}');
    } else {
      print('DEBUG: User not logged in');
    }
  }
  
  Future<void> login(String nip, String password) async {
    try {
      isLoading.value = true;
      
      final result = await _authService.login(
        nip: nip,
        password: password,
      );
      
      if (result['success'] == true) {
        userData.value = result['user'];
        isLoggedIn.value = true;
        
        print('DEBUG: Login success, userData: ${userData.value}');
        
        Get.offAllNamed('/home');
        Get.snackbar(
          'Berhasil',
          result['message'] ?? 'Login berhasil',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFF10B981),
          colorText: const Color(0xFFFFFFFF),
        );
      } else {
        print('DEBUG: Login failed: ${result['message']}');
        Get.snackbar(
          'Gagal',
          result['message'] ?? 'Login gagal',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFDC2626),
          colorText: const Color(0xFFFFFFFF),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Koneksi ke server gagal: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFDC2626),
        colorText: const Color(0xFFFFFFFF),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> logout() async {
    try {
      await _authService.logout();
      userData.value = null;
      isLoggedIn.value = false;
      
      Get.offAllNamed('/login');
      Get.snackbar(
        'Berhasil',
        'Logout berhasil',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFF10B981),
        colorText: const Color(0xFFFFFFFF),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Logout gagal: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFDC2626),
        colorText: const Color(0xFFFFFFFF),
      );
    }
  }
  
  String get userName => userData.value?['nama'] ?? 'User';
  String get userSektor => userData.value?['sektor'] ?? '-';
  String get userRegu => userData.value?['regu'] ?? '-';
  String get userJabatan => userData.value?['jabatan'] ?? '-';
  String get userNip => userData.value?['nip'] ?? '-';
}
