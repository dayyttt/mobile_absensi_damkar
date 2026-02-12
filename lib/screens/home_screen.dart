import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import '../controllers/auth_controller.dart';
import '../controllers/attendance_controller.dart';
import '../controllers/settings_controller.dart';
import '../widgets/header_widget.dart';
import '../widgets/my_attendance_card.dart';
import '../widgets/attendance_progress_card.dart';
import '../widgets/quick_stats_card.dart';
import '../widgets/next_schedule_card.dart';
import '../widgets/shift_card.dart';
import '../widgets/fake_gps_blocker.dart';
import '../services/location_service.dart';
import 'camera_screen.dart';
import 'photo_preview_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  int _selectedIndex = 0;
  
  final authController = Get.find<AuthController>();
  final attendanceController = Get.put(AttendanceController());
  final settingsController = Get.put(SettingsController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    // When app comes to foreground, refresh attendance data
    if (state == AppLifecycleState.resumed) {
      attendanceController.fetchTodayAttendances();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Content untuk setiap tab
    Widget currentScreen;
    switch (_selectedIndex) {
      case 0:
        currentScreen = _buildHomeContent();
        break;
      case 1:
        currentScreen = const HistoryScreen();
        break;
      case 2:
        currentScreen = const ProfileScreen();
        break;
      default:
        currentScreen = _buildHomeContent();
    }
    
    return FakeGpsBlocker(
      child: Scaffold(
        body: currentScreen,
        floatingActionButton: _selectedIndex == 0
            ? FloatingActionButton.extended(
                onPressed: () {
                  _showAbsenDialog();
                },
                backgroundColor: const Color(0xFFDC2626),
                foregroundColor: Colors.white,
                elevation: 4,
                icon: const Icon(Icons.fingerprint, size: 24, color: Colors.white),
                label: const Text(
                  'Absen',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
              )
            : null,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            border: const Border(
              top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.home, 'Beranda', 0),
                  _buildNavItem(Icons.history, 'Riwayat', 1),
                  _buildNavItem(Icons.account_circle, 'Profil', 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: Obx(() {
        final userData = authController.userData.value;
        
        // Show loading while checking auth
        if (authController.isLoading.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Memuat data...'),
              ],
            ),
          );
        }
        
        // If userData is null, try to reload
        if (userData == null) {
          // Try to reload user data
          Future.delayed(Duration.zero, () {
            authController.checkLoginStatus();
          });
          
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Memuat profil...'),
              ],
            ),
          );
        }
        
        return Column(
          children: [
            HeaderWidget(userData: userData),
            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFFDC2626),
                onRefresh: () async {
                  await Future.wait([
                    attendanceController.fetchTodayAttendances(),
                    attendanceController.fetchHistory(),
                    settingsController.fetchSettings(),
                  ]);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const AttendanceProgressCard(),
                      const SizedBox(height: 16),
                      const NextScheduleCard(),
                      const SizedBox(height: 16),
                      MyAttendanceCard(userData: userData),
                      const SizedBox(height: 16),
                      const QuickStatsCard(),
                      const SizedBox(height: 16),
                      ShiftCard(userData: userData),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() => _selectedIndex = index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFFDC2626) : const Color(0xFF4B5563),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: isSelected ? const Color(0xFFDC2626) : const Color(0xFF4B5563),
            ),
          ),
        ],
      ),
    );
  }

  void _showAbsenDialog() async {
    final now = DateTime.now();
    final hour = now.hour;
    final userData = authController.userData.value;
    
    if (userData == null) return;
    
    // Check and request location permission first
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar(
          'Izin Lokasi Diperlukan',
          'Aplikasi memerlukan akses lokasi untuk validasi area absensi',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFDC2626),
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        return;
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      _showLocationPermissionDialog();
      return;
    }
    
    // Check if location service is enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.location_off, color: Color(0xFFDC2626)),
              SizedBox(width: 8),
              Text('GPS Tidak Aktif'),
            ],
          ),
          content: const Text(
            'Silakan aktifkan GPS/Lokasi di pengaturan perangkat Anda untuk melakukan absensi.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Geolocator.openLocationSettings();
              },
              child: const Text('Buka Pengaturan'),
            ),
          ],
        ),
      );
      return;
    }
    
    // Tentukan session yang sesuai
    String recommendedSession = '';
    if (hour >= 7 && hour < 12) {
      recommendedSession = 'Pagi';
    } else if (hour >= 19 && hour < 24) {
      recommendedSession = 'Malam';
    } else {
      recommendedSession = 'Pulang';
    }
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Title
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.fingerprint,
                        color: Color(0xFFDC2626),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Absen Sekarang',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          Text(
                            'Pilih jenis absen dan ambil foto',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // User Info Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            userData['nama']?.toString().substring(0, 1).toUpperCase() ?? 'U',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userData['nama']?.toString() ?? '',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${userData['sektor']} - Regu ${userData['regu']}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF4B5563),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Absen Options
                const Text(
                  'Pilih Jenis Absen',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 12),
                
                Obx(() {
                  // Get today's attendances reactively
                  final todayAttendances = attendanceController.todayAttendances;
                  final hasPagi = todayAttendances.any((att) => att['session'] == 'Pagi');
                  final hasMalam = todayAttendances.any((att) => att['session'] == 'Malam');
                  final hasPulang = todayAttendances.any((att) => att['session'] == 'Pulang');
                  
                  return Column(
                    children: [
                      _buildAbsenButtonWithValidation(
                        'Absen Pagi',
                        Icons.wb_sunny,
                        settingsController.getScheduleTime('pagi'),
                        recommendedSession == 'Pagi',
                        const Color(0xFFF59E0B),
                        isEnabled: !hasPagi,
                        statusMessage: hasPagi ? 'Sudah Absen' : null,
                      ),
                      const SizedBox(height: 8),
                      _buildAbsenButtonWithValidation(
                        'Absen Malam',
                        Icons.nightlight,
                        settingsController.getScheduleTime('malam'),
                        recommendedSession == 'Malam',
                        const Color(0xFF8B5CF6),
                        isEnabled: !hasMalam,
                        statusMessage: hasMalam ? 'Sudah Absen' : null,
                      ),
                      const SizedBox(height: 8),
                      _buildAbsenButtonWithValidation(
                        'Absen Pulang',
                        Icons.logout,
                        settingsController.getScheduleTime('pulang'),
                        recommendedSession == 'Pulang',
                        const Color(0xFF10B981),
                        isEnabled: !hasPulang,
                        statusMessage: hasPulang ? 'Sudah Absen' : null,
                      ),
                    ],
                  );
                }),
                
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAbsenButtonWithValidation(
    String label,
    IconData icon,
    String time,
    bool isRecommended,
    Color color, {
    required bool isEnabled,
    String? statusMessage,
  }) {
    return InkWell(
      onTap: isEnabled
          ? () {
              Navigator.pop(context);
              _openCamera(label);
            }
          : () {
              // Show message why disabled
              if (statusMessage != null) {
                Get.snackbar(
                  'Tidak Bisa Absen',
                  statusMessage,
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: const Color(0xFFDC2626),
                  colorText: Colors.white,
                  duration: const Duration(seconds: 2),
                );
              }
            },
      borderRadius: BorderRadius.circular(16),
      child: Opacity(
        opacity: isEnabled ? 1.0 : 0.5,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isRecommended && isEnabled
                ? color.withValues(alpha: 0.1)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isRecommended && isEnabled
                  ? color
                  : const Color(0xFFE5E7EB),
              width: isRecommended && isEnabled ? 2 : 1,
            ),
            boxShadow: isRecommended && isEnabled
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isRecommended && isEnabled
                      ? color
                      : color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 24,
                  color: isRecommended && isEnabled ? Colors.white : color,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          label,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: isEnabled
                                ? (isRecommended ? color : const Color(0xFF111827))
                                : const Color(0xFF9CA3AF),
                          ),
                        ),
                        if (isRecommended && isEnabled) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Sekarang',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                        if (statusMessage != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              statusMessage,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF6B7280),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isEnabled ? Icons.camera_alt : Icons.lock,
                size: 20,
                color: isEnabled
                    ? (isRecommended ? color : const Color(0xFF9CA3AF))
                    : const Color(0xFF9CA3AF),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openCamera(String jenisAbsen) async {
    // Request camera permission
    final status = await Permission.camera.request();
    
    if (status.isGranted) {
      if (!mounted) return;
      
      // Open camera screen
      final imagePath = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) => CameraScreen(
            jenisAbsen: jenisAbsen,
          ),
        ),
      );
      
      if (imagePath != null && mounted) {
        // Show preview
        final confirmed = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => PhotoPreviewScreen(
              imagePath: imagePath,
              jenisAbsen: jenisAbsen,
            ),
          ),
        );
        
        if (confirmed == true && mounted) {
          _processAbsen(jenisAbsen, imagePath);
        }
      }
    } else if (status.isDenied) {
      if (!mounted) return;
      _showPermissionDialog();
    } else if (status.isPermanentlyDenied) {
      if (!mounted) return;
      _showPermissionDialog(isPermanent: true);
    }
  }

  void _showPermissionDialog({bool isPermanent = false}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Izin Kamera Diperlukan'),
        content: Text(
          isPermanent
              ? 'Aplikasi memerlukan akses kamera untuk absensi. Silakan aktifkan izin kamera di pengaturan aplikasi.'
              : 'Aplikasi memerlukan akses kamera untuk mengambil foto saat absensi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          if (isPermanent)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                openAppSettings();
              },
              child: const Text('Buka Pengaturan'),
            )
          else
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _openCamera('Absen');
              },
              child: const Text('Izinkan'),
            ),
        ],
      ),
    );
  }

  Future<void> _processAbsen(String jenisAbsen, String imagePath) async {
    // Show loading
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
      barrierDismissible: false,
    );
    
    // Get GPS location
    Position? position;
    try {
      // Use LocationService to check for fake GPS and get position
      position = await LocationService.getCurrentLocation();
    } catch (e) {
      Get.back(); // Close loading
      Get.snackbar(
        'Error GPS',
        e.toString().replaceAll('Exception: ', ''),
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
      return;
    }
    
    // Check if position is null
    if (position == null) {
      Get.back(); // Close loading
      Get.snackbar(
        'Error GPS',
        'Gagal mendapatkan lokasi. Pastikan GPS aktif dan izin lokasi diberikan.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFDC2626),
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
      return;
    }
    
    final latitude = position.latitude;
    final longitude = position.longitude;
    
    // Extract session name from jenisAbsen (e.g., "Absen Pagi" -> "Pagi")
    final session = jenisAbsen.replaceAll('Absen ', '');
    
    // Validate location and time first
    final validation = await attendanceController.validateAttendance(
      session: session,
      latitude: latitude,
      longitude: longitude,
    );
    
    // Close loading
    Get.back();
    
    // Check validation result
    if (validation['success'] == true) {
      final data = validation['data'];
      final canCheckIn = data['can_check_in'] ?? false;
      
      if (!canCheckIn) {
        // Show validation error
        final locationData = data['location'];
        final timeData = data['time'];
        final alreadyCheckedIn = data['already_checked_in'] ?? false;
        
        String title = 'Tidak Bisa Absen';
        String message = data['message'] ?? 'Validasi gagal';
        IconData icon = Icons.error;
        Color iconColor = const Color(0xFFDC2626);
        
        if (alreadyCheckedIn) {
          icon = Icons.check_circle;
          iconColor = const Color(0xFF10B981);
        } else if (!(locationData['is_valid'] ?? false)) {
          icon = Icons.location_off;
          message = locationData['message'] ?? message;
        } else if (!(timeData['is_valid'] ?? false)) {
          icon = Icons.access_time;
          message = timeData['message'] ?? message;
        }
        
        if (!mounted) return;
        
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 8),
                Expanded(child: Text(title)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message),
                const SizedBox(height: 16),
                if (locationData != null) ...[
                  const Divider(),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        locationData['is_valid'] ? Icons.check_circle : Icons.cancel,
                        size: 16,
                        color: locationData['is_valid'] 
                            ? const Color(0xFF10B981) 
                            : const Color(0xFFDC2626),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Lokasi: ${locationData['distance']}m dari kantor (max: ${locationData['max_distance']}m)',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
                if (timeData != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        timeData['is_valid'] ? Icons.check_circle : Icons.cancel,
                        size: 16,
                        color: timeData['is_valid'] 
                            ? const Color(0xFF10B981) 
                            : const Color(0xFFDC2626),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Waktu: ${timeData['current']} (${timeData['start']} - ${timeData['end']})',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }
    }
    
    // Validation passed, proceed with submission
    if (!mounted) return;
    
    // Show loading again
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
      barrierDismissible: false,
    );
    
    // Submit attendance
    final result = await attendanceController.submitAttendance(
      session: session,
      latitude: latitude,
      longitude: longitude,
      photoPath: imagePath,
      status: 'Hadir',
      locationAddress: 'Kantor Damkar',
    );
    
    // Close loading
    Get.back();
    
    if (result['success'] == true && mounted) {
      // Success - show success dialog
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF059669)),
              SizedBox(width: 8),
              Text('Absen Berhasil!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$jenisAbsen berhasil dicatat'),
              const SizedBox(height: 8),
              Text('Waktu: ${DateTime.now().toString().substring(0, 19)}'),
              const SizedBox(height: 16),
              const Text(
                'Data tersimpan:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              const SizedBox(height: 4),
              const Text('✅ Waktu absen', style: TextStyle(fontSize: 11)),
              const Text('✅ Foto selfie', style: TextStyle(fontSize: 11)),
              const Text('✅ Lokasi GPS', style: TextStyle(fontSize: 11)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      
      // Refresh data in background after dialog closed
      if (mounted) {
        attendanceController.fetchTodayAttendances();
      }
    }
  }

  void _showLocationPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Izin Lokasi Diperlukan'),
        content: const Text(
          'Aplikasi memerlukan akses lokasi untuk memvalidasi area absensi. Silakan aktifkan izin lokasi di pengaturan aplikasi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Geolocator.openLocationSettings();
            },
            child: const Text('Buka Pengaturan'),
          ),
        ],
      ),
    );
  }
}
