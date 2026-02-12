import 'package:flutter/material.dart';

class TodayScheduleCard extends StatelessWidget {
  const TodayScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Get real schedule from API
    final schedules = [
      {
        'time': '07:00',
        'title': 'Apel Pagi',
        'location': 'Lapangan Upacara',
        'isDone': true,
      },
      {
        'time': '08:00',
        'title': 'Pemeriksaan Peralatan',
        'location': 'Gudang Alat',
        'isDone': true,
      },
      {
        'time': '10:00',
        'title': 'Latihan Rutin',
        'location': 'Area Latihan',
        'isDone': false,
      },
      {
        'time': '14:00',
        'title': 'Briefing Shift Malam',
        'location': 'Ruang Rapat',
        'isDone': false,
      },
    ];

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
                'Jadwal Hari Ini',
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
                  '${schedules.where((s) => s['isDone'] == true).length}/${schedules.length}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF059669),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...schedules.map((schedule) => _buildScheduleItem(
            schedule['time'] as String,
            schedule['title'] as String,
            schedule['location'] as String,
            schedule['isDone'] as bool,
          )),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String time, String title, String location, bool isDone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          // Time
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              time,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isDone ? const Color(0xFF9CA3AF) : const Color(0xFF111827),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Indicator
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: isDone ? const Color(0xFF059669) : const Color(0xFFDC2626),
              shape: BoxShape.circle,
              border: Border.all(
                color: isDone ? const Color(0xFFBBF7D0) : const Color(0xFFFECACA),
                width: 2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDone 
                    ? const Color(0xFFF9FAFB) 
                    : const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDone 
                      ? const Color(0xFFE5E7EB) 
                      : const Color(0xFFFECACA),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isDone ? const Color(0xFF6B7280) : const Color(0xFF111827),
                      decoration: isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 12,
                        color: isDone ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDone ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
