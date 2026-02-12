import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SettingsController extends GetxController {
  final settings = <String, dynamic>{}.obs;
  final isLoading = false.obs;
  
  static const String baseUrl = 'http://192.168.0.163:8000/api';
  
  @override
  void onInit() {
    super.onInit();
    fetchSettings();
  }
  
  Future<void> fetchSettings() async {
    try {
      isLoading.value = true;
      
      final response = await http.get(
        Uri.parse('$baseUrl/settings'),
        headers: {
          'Accept': 'application/json',
        },
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          settings.value = data['data'];
        }
      }
    } catch (e) {
      // Error fetching settings, use defaults
      settings.value = {
        'location': {
          'latitude': -6.200000,
          'longitude': 106.816666,
          'radius': 100,
        },
        'schedule': {
          'morning': {'start': '07:00', 'end': '08:00'},
          'night': {'start': '19:00', 'end': '20:00'},
          'checkout': {'start': '16:00', 'end': '17:00'},
        }
      };
    } finally {
      isLoading.value = false;
    }
  }
  
  // Get schedule time for specific session
  String getScheduleTime(String session) {
    final schedule = settings['schedule'];
    if (schedule == null) return '00:00 - 23:59';
    
    Map<String, dynamic>? sessionData;
    switch (session.toLowerCase()) {
      case 'pagi':
        sessionData = schedule['morning'];
        break;
      case 'malam':
        sessionData = schedule['night'];
        break;
      case 'pulang':
        sessionData = schedule['checkout'];
        break;
    }
    
    if (sessionData == null) return '00:00 - 23:59';
    
    final start = sessionData['start'] ?? '00:00';
    final end = sessionData['end'] ?? '23:59';
    return '$start - $end';
  }
  
  // Get office location
  Map<String, double> getOfficeLocation() {
    final location = settings['location'];
    if (location == null) {
      return {
        'latitude': -6.200000,
        'longitude': 106.816666,
      };
    }
    
    return {
      'latitude': double.tryParse(location['latitude']?.toString() ?? '-6.200000') ?? -6.200000,
      'longitude': double.tryParse(location['longitude']?.toString() ?? '106.816666') ?? 106.816666,
    };
  }
  
  // Get attendance radius
  int getAttendanceRadius() {
    final location = settings['location'];
    if (location == null) return 100;
    
    return int.tryParse(location['radius']?.toString() ?? '100') ?? 100;
  }
}
