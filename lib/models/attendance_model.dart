class AttendanceRecord {
  final DateTime date;
  final String type; // Pagi, Malam, Pulang
  final String time;
  final String status; // Hadir, Terlambat, Izin, Sakit
  final String location;
  final String? photoPath;

  AttendanceRecord({
    required this.date,
    required this.type,
    required this.time,
    required this.status,
    required this.location,
    this.photoPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'type': type,
      'time': time,
      'status': status,
      'location': location,
      'photoPath': photoPath,
    };
  }

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      date: DateTime.parse(json['date']),
      type: json['type'],
      time: json['time'],
      status: json['status'],
      location: json['location'],
      photoPath: json['photoPath'],
    );
  }
}

class AttendanceData {
  final int totalPersonel;
  final int hadir;
  final int izin;
  final int sakit;
  final String lastUpdate;
  final String session;

  AttendanceData({
    required this.totalPersonel,
    required this.hadir,
    required this.izin,
    required this.sakit,
    required this.lastUpdate,
    required this.session,
  });

  double get percentage => (hadir / totalPersonel) * 100;
  double get hadirPercentage => (hadir / totalPersonel) * 100;
  double get izinPercentage => ((izin + sakit) / totalPersonel) * 100;
  int get totalIzinSakit => izin + sakit;
}

class ShiftData {
  final String regu;
  final String jamMulai;
  final String jamSelesai;
  final String session;

  ShiftData({
    required this.regu,
    required this.jamMulai,
    required this.jamSelesai,
    required this.session,
  });
}

class SectorData {
  final String name;
  final String location;
  final String icon;
  final int totalPersonel;
  final int hadir;
  final int izin;
  final int sakit;
  final ReguStatus reguA;
  final ReguStatus reguB;
  final ReguStatus reguC;

  SectorData({
    required this.name,
    required this.location,
    required this.icon,
    required this.totalPersonel,
    required this.hadir,
    required this.izin,
    required this.sakit,
    required this.reguA,
    required this.reguB,
    required this.reguC,
  });

  double get percentage => (hadir / totalPersonel) * 100;
  
  String get status {
    if (izin + sakit == 0) {
      return 'Lengkap';
    } else if (percentage >= 90) {
      return 'Baik';
    } else {
      return 'Perlu Perhatian';
    }
  }
}

class ReguStatus {
  final String name;
  final String status; // On-Duty, Standby, Off
  final int totalPersonel;
  final int hadir;

  ReguStatus({
    required this.name,
    required this.status,
    required this.totalPersonel,
    required this.hadir,
  });

  double get percentage => (hadir / totalPersonel) * 100;
}
