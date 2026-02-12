import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/attendance_controller.dart';
import '../controllers/settings_controller.dart';

class NextScheduleCard extends StatelessWidget {
  const NextScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    final attendanceController = Get.find<AttendanceController>();
    final settingsController = Get.find<SettingsController>();
    
    return Obx(() {
      final todayAttendances = attendanceController.todayAttendances;
      final hasPagi = todayAttendances.any((att) => att['session'] == 'Pagi');
      final hasMalam = todayAttendances.any((att) => att['session'] == 'Malam');
      final hasPulang = todayAttendances.any((att) => att['session'] == 'Pulang');
      
      String nextSession = '';
      String nextTime = '';
      IconData nextIcon = Icons.schedule;
      Color nextColor = const Color(0xFFF59E0B);
      
      if (!hasPagi) {
        nextSession = 'Absen Pagi';
        nextTime = settingsController.getScheduleTime('pagi');
        nextIcon = Icons.wb_sunny;
        nextColor = const Color(0xFFF59E0B);
      } else if (!hasMalam) {
        nextSession = 'Absen Malam';
        nextTime = settingsController.getScheduleTime('malam');
        nextIcon = Icons.nightlight;
        nextColor = const Color(0xFF8B5CF6);
      } else if (!hasPulang) {
        nextSession = 'Absen Pulang';
        nextTime = settingsController.getScheduleTime('pulang');
        nextIcon = Icons.logout;
        nextColor = const Color(0xFF10B981);
      } else {
        nextSession = 'Semua Lengkap';
        nextTime = 'Selesai untuk hari ini';
        nextIcon = Icons.check_circle;
        nextColor = const Color(0xFF10B981);
      }
      
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: nextColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                nextIcon,
                color: nextColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jadwal Berikutnya',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nextSession,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        nextTime,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
