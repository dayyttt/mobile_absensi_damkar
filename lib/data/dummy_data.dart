import '../models/attendance_model.dart';

class DummyData {
  // Data kehadiran saat ini
  static AttendanceData getCurrentAttendance() {
    return AttendanceData(
      totalPersonel: 250,
      hadir: 238,
      izin: 8,
      sakit: 4,
      lastUpdate: '19:42 WIB',
      session: 'Malam', // Pagi, Malam, Pulang
    );
  }

  // Data shift saat ini
  static ShiftData getCurrentShift() {
    return ShiftData(
      regu: 'B',
      jamMulai: '19:00',
      jamSelesai: '07:00',
      session: 'Malam',
    );
  }

  // Data 7 sektor dengan 3 regu masing-masing
  static List<SectorData> getAllSectors() {
    return [
      // Sektor 1: Pusat
      SectorData(
        name: 'Sektor Pusat',
        location: 'Jakarta Pusat',
        icon: 'local_fire_department',
        totalPersonel: 36, // ~250/7
        hadir: 36,
        izin: 0,
        sakit: 0,
        reguA: ReguStatus(
          name: 'A',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 12,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 12,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'Off',
          totalPersonel: 12,
          hadir: 12,
        ),
      ),

      // Sektor 2: Utara
      SectorData(
        name: 'Sektor Utara',
        location: 'Tanjung Priok',
        icon: 'apartment',
        totalPersonel: 36,
        hadir: 33,
        izin: 2,
        sakit: 1,
        reguA: ReguStatus(
          name: 'A',
          status: 'Off',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 11,
        ),
      ),

      // Sektor 3: Selatan
      SectorData(
        name: 'Sektor Selatan',
        location: 'Kebayoran',
        icon: 'location_on',
        totalPersonel: 36,
        hadir: 35,
        izin: 1,
        sakit: 0,
        reguA: ReguStatus(
          name: 'A',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 12,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'Off',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 12,
        ),
      ),

      // Sektor 4: Barat
      SectorData(
        name: 'Sektor Barat',
        location: 'Cengkareng',
        icon: 'explore',
        totalPersonel: 36,
        hadir: 34,
        izin: 1,
        sakit: 1,
        reguA: ReguStatus(
          name: 'A',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'Off',
          totalPersonel: 12,
          hadir: 12,
        ),
      ),

      // Sektor 5: Timur
      SectorData(
        name: 'Sektor Timur',
        location: 'Jatinegara',
        icon: 'near_me',
        totalPersonel: 35,
        hadir: 33,
        izin: 2,
        sakit: 0,
        reguA: ReguStatus(
          name: 'A',
          status: 'Off',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'Standby',
          totalPersonel: 11,
          hadir: 11,
        ),
      ),

      // Sektor 6: Kepulauan Seribu
      SectorData(
        name: 'Sektor Kepulauan',
        location: 'Kepulauan Seribu',
        icon: 'sailing',
        totalPersonel: 35,
        hadir: 33,
        izin: 1,
        sakit: 1,
        reguA: ReguStatus(
          name: 'A',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'Off',
          totalPersonel: 11,
          hadir: 11,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 11,
        ),
      ),

      // Sektor 7: Bandara
      SectorData(
        name: 'Sektor Bandara',
        location: 'Soekarno-Hatta',
        icon: 'flight',
        totalPersonel: 36,
        hadir: 34,
        izin: 1,
        sakit: 1,
        reguA: ReguStatus(
          name: 'A',
          status: 'On-Duty',
          totalPersonel: 12,
          hadir: 11,
        ),
        reguB: ReguStatus(
          name: 'B',
          status: 'Standby',
          totalPersonel: 12,
          hadir: 12,
        ),
        reguC: ReguStatus(
          name: 'C',
          status: 'Off',
          totalPersonel: 12,
          hadir: 11,
        ),
      ),
    ];
  }

  // Jadwal absen (3x sehari)
  static List<Map<String, String>> getAbsenSchedule() {
    return [
      {
        'session': 'Pagi',
        'time': '07:00 - 08:00',
        'description': 'Absen masuk shift pagi',
      },
      {
        'session': 'Malam',
        'time': '19:00 - 20:00',
        'description': 'Absen masuk shift malam',
      },
      {
        'session': 'Pulang',
        'time': 'Sesuai shift',
        'description': 'Absen pulang shift',
      },
    ];
  }
}
