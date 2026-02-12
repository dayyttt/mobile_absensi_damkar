import 'package:flutter/material.dart';

class ShiftCard extends StatelessWidget {
  final Map<String, dynamic> userData;
  
  const ShiftCard({
    super.key,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    // Determine shift based on regu
    final regu = userData['regu']?.toString() ?? 'A';
    String session;
    String jamMulai;
    String jamSelesai;
    
    // Shift schedule based on regu
    switch (regu) {
      case 'A':
        session = 'Pagi';
        jamMulai = '07:00';
        jamSelesai = '19:00';
        break;
      case 'B':
        session = 'Malam';
        jamMulai = '19:00';
        jamSelesai = '07:00';
        break;
      case 'C':
        session = 'Siang';
        jamMulai = '13:00';
        jamSelesai = '21:00';
        break;
      default:
        session = 'Pagi';
        jamMulai = '07:00';
        jamSelesai = '19:00';
    }
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: const Icon(
                  Icons.schedule,
                  color: Color(0xFF4B5563),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Shift Anda',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Regu $regu - $session',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTimeInfo('Masuk', jamMulai, Icons.login),
                Container(
                  width: 1,
                  height: 30,
                  color: const Color(0xFFE5E7EB),
                ),
                _buildTimeInfo('Pulang', jamSelesai, Icons.logout),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeInfo(String label, String time, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF4B5563)),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF4B5563),
          ),
        ),
        Text(
          time,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
      ],
    );
  }
}
