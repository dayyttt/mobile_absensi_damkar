import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/attendance_controller.dart';
import '../utils/date_formatter.dart';

class MyAttendanceCard extends StatelessWidget {
  final Map<String, dynamic> userData;
  
  const MyAttendanceCard({
    super.key,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    final attendanceController = Get.find<AttendanceController>();
    
    return Obx(() {
      // Get today's attendances from API
      final todayAttendances = attendanceController.todayAttendances;
      
      // Check which sessions are completed
      final hasPagi = todayAttendances.any((att) => att['session'] == 'Pagi');
      final hasMalam = todayAttendances.any((att) => att['session'] == 'Malam');
      final hasPulang = todayAttendances.any((att) => att['session'] == 'Pulang');
      
      // Get times
      final pagiTime = todayAttendances
          .firstWhereOrNull((att) => att['session'] == 'Pagi')?['time'] ?? '-';
      final malamTime = todayAttendances
          .firstWhereOrNull((att) => att['session'] == 'Malam')?['time'] ?? '-';
      final pulangTime = todayAttendances
          .firstWhereOrNull((att) => att['session'] == 'Pulang')?['time'] ?? '-';
      
      return Container(
        padding: const EdgeInsets.all(20),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Absensi Hari Ini',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xFFBBF7D0)),
                  ),
                  child: Text(
                    DateFormatter.formatShortDate(DateTime.now()),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF059669),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildAbsenStatus(
                    'Pagi',
                    Icons.wb_sunny,
                    hasPagi,
                    pagiTime,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildAbsenStatus(
                    'Malam',
                    Icons.nightlight,
                    hasMalam,
                    malamTime,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildAbsenStatus(
                    'Pulang',
                    Icons.logout,
                    hasPulang,
                    pulangTime,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDC2626),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.info_outline,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Jangan lupa absen 3x sehari:\nPagi, Malam, dan Pulang',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildAbsenStatus(String label, IconData icon, bool isDone, String time) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFF0FDF4) : const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDone ? const Color(0xFFBBF7D0) : const Color(0xFFFECACA),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isDone ? const Color(0xFF059669) : const Color(0xFFDC2626),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isDone ? const Color(0xFF059669) : const Color(0xFFDC2626),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            time,
            style: TextStyle(
              fontSize: 10,
              color: isDone ? const Color(0xFF059669) : const Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 4),
          Icon(
            isDone ? Icons.check_circle : Icons.cancel,
            color: isDone ? const Color(0xFF059669) : const Color(0xFF9CA3AF),
            size: 16,
          ),
        ],
      ),
    );
  }
}
