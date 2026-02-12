import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../services/auth_service.dart';

class AttendanceController extends GetxController {
  final AuthService _authService = AuthService();
  
  final isLoading = false.obs;
  final todayAttendances = <Map<String, dynamic>>[].obs;
  final attendanceHistory = <Map<String, dynamic>>[].obs;
  final lastFetchDate = Rx<DateTime?>(null);
  
  static const String baseUrl = 'http://192.168.0.163:8000/api';
  
  @override
  void onInit() {
    super.onInit();
    fetchTodayAttendances();
    fetchHistory();
  }
  
  @override
  void onReady() {
    super.onReady();
    // Check if need to refresh when app comes to foreground
    ever(lastFetchDate, (_) => _checkIfNeedRefresh());
  }
  
  void _checkIfNeedRefresh() {
    final last = lastFetchDate.value;
    if (last == null) return;
    
    final now = DateTime.now();
    // If last fetch was on a different day, refresh
    if (last.year != now.year || last.month != now.month || last.day != now.day) {
      print('DEBUG: New day detected, refreshing attendance data');
      fetchTodayAttendances();
    }
  }
  
  Future<void> fetchTodayAttendances() async {
    try {
      final token = await _authService.getToken();
      if (token == null) return;
      
      final response = await http.get(
        Uri.parse('$baseUrl/attendance/today'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          todayAttendances.value = List<Map<String, dynamic>>.from(
            data['data']['attendances'] ?? []
          );
          lastFetchDate.value = DateTime.now();
          print('DEBUG: Fetched ${todayAttendances.length} today attendances');
        }
      }
    } catch (e) {
      print('DEBUG: Error fetching today attendances: $e');
    }
  }
  
  Future<void> fetchHistory() async {
    try {
      final token = await _authService.getToken();
      if (token == null) return;
      
      final response = await http.get(
        Uri.parse('$baseUrl/attendance/history'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          attendanceHistory.value = List<Map<String, dynamic>>.from(
            data['data'] ?? []
          );
          print('DEBUG: Fetched ${attendanceHistory.length} history records');
          // Print first 3 records to debug
          for (var i = 0; i < attendanceHistory.length && i < 3; i++) {
            print('DEBUG: Record $i - Session: ${attendanceHistory[i]['session']}, Date: ${attendanceHistory[i]['date']}');
          }
        }
      } else {
        print('DEBUG: History fetch failed with status ${response.statusCode}');
        print('DEBUG: Response body: ${response.body}');
      }
    } catch (e) {
      print('DEBUG: Error fetching history: $e');
    }
  }
  
  Future<Map<String, dynamic>> validateAttendance({
    required String session,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        return {
          'success': false,
          'message': 'Token tidak ditemukan',
        };
      }
      
      final response = await http.post(
        Uri.parse('$baseUrl/attendance/validate'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'session': session,
          'latitude': latitude,
          'longitude': longitude,
        }),
      );
      
      final data = jsonDecode(response.body);
      return data;
    } catch (e) {
      return {
        'success': false,
        'message': 'Koneksi ke server gagal: $e',
      };
    }
  }
  
  Future<Map<String, dynamic>> submitAttendance({
    required String session,
    required double latitude,
    required double longitude,
    required String photoPath,
    String status = 'Hadir',
    String? notes,
    String? locationAddress,
  }) async {
    try {
      isLoading.value = true;
      
      final token = await _authService.getToken();
      if (token == null) {
        return {
          'success': false,
          'message': 'Token tidak ditemukan',
        };
      }
      
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/attendance'),
      );
      
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';
      
      request.fields['session'] = session;
      request.fields['latitude'] = latitude.toString();
      request.fields['longitude'] = longitude.toString();
      request.fields['status'] = status;
      
      if (notes != null) {
        request.fields['notes'] = notes;
      }
      
      if (locationAddress != null) {
        request.fields['location_address'] = locationAddress;
      }
      
      // Add photo
      request.files.add(
        await http.MultipartFile.fromPath('photo', photoPath),
      );
      
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        // Don't auto-refresh here, let the caller handle it
        // This prevents blocking the UI
        
        return {
          'success': true,
          'message': data['message'],
          'data': data['data'],
        };
      } else {
        Get.snackbar(
          'Gagal',
          data['message'] ?? 'Absensi gagal',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFDC2626),
          colorText: Colors.white,
        );
        
        return {
          'success': false,
          'message': data['message'] ?? 'Absensi gagal',
        };
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Koneksi ke server gagal: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
      );
      
      return {
        'success': false,
        'message': 'Koneksi ke server gagal: $e',
      };
    } finally {
      isLoading.value = false;
    }
  }
  
  bool hasAttendedSession(String session) {
    return todayAttendances.any((att) => att['session'] == session);
  }
  
  String? getSessionTime(String session) {
    final attendance = todayAttendances.firstWhereOrNull(
      (att) => att['session'] == session
    );
    return attendance?['time'];
  }
}
