import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/location_service.dart';
import '../services/auth_service.dart';

class FakeGpsBlocker extends StatefulWidget {
  final Widget child;

  const FakeGpsBlocker({Key? key, required this.child}) : super(key: key);

  @override
  State<FakeGpsBlocker> createState() => _FakeGpsBlockerState();
}

class _FakeGpsBlockerState extends State<FakeGpsBlocker> {
  bool _isFakeGpsDetected = false;
  Timer? _checkTimer;

  @override
  void initState() {
    super.initState();
    _startChecking();
  }

  void _startChecking() {
    // Check immediately
    _checkFakeGps();
    
    // Then check every 3 seconds
    _checkTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _checkFakeGps();
    });
  }

  Future<void> _checkFakeGps() async {
    try {
      bool isMock = await LocationService.isMockLocationEnabled();
      
      if (mounted) {
        // If fake GPS detected and wasn't detected before, log it to backend
        if (isMock && !_isFakeGpsDetected) {
          _logFakeGpsToBackend();
        }
        
        setState(() {
          _isFakeGpsDetected = isMock;
        });
        
        if (isMock && !Get.isDialogOpen!) {
          _showFakeGpsDialog();
        } else if (!isMock && Get.isDialogOpen!) {
          Get.back();
        }
      }
    } catch (e) {
      print('Error checking fake GPS: $e');
    }
  }

  Future<void> _logFakeGpsToBackend() async {
    try {
      final authService = AuthService();
      final token = await authService.getToken();
      
      if (token == null) return;
      
      final response = await http.post(
        Uri.parse('http://192.168.0.163:8000/api/fake-gps-log'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'device_info': 'Android Device', // Could get actual device info
          'app_version': '1.0.0',
        }),
      );
      
      if (response.statusCode == 200) {
        print('Fake GPS logged to backend');
      }
    } catch (e) {
      print('Error logging fake GPS: $e');
    }
  }

  void _showFakeGpsDialog() {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false, // Prevent back button
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.location_off,
                    size: 40,
                    color: Colors.red.shade600,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Title
                Text(
                  'Fake GPS Terdeteksi!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                
                // Message
                Text(
                  'Aplikasi mendeteksi penggunaan fake GPS atau mock location. Untuk keamanan data absensi, Anda harus menonaktifkan aplikasi fake GPS terlebih dahulu.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                // Instructions
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, 
                            size: 20, 
                            color: Colors.orange.shade700
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Cara Menonaktifkan:',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '1. Buka Pengaturan HP\n'
                        '2. Pilih Opsi Pengembang\n'
                        '3. Matikan "Mock Location" atau "Lokasi Palsu"\n'
                        '4. Tutup aplikasi fake GPS\n'
                        '5. Kembali ke aplikasi ini',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                
                // Checking indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.red.shade600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Memeriksa status...',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  @override
  void dispose() {
    _checkTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
