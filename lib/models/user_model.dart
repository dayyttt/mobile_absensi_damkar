class UserModel {
  final String id;
  final String nama;
  final String nip; // Nomor Induk Pegawai (ganti dari NRP)
  final String sektor;
  final String regu; // A, B, C
  final String jabatan; // Anggota, Komandan Regu, Komandan Sektor
  final String foto;
  final String noTelp;

  UserModel({
    required this.id,
    required this.nama,
    required this.nip,
    required this.sektor,
    required this.regu,
    required this.jabatan,
    required this.foto,
    required this.noTelp,
  });

  // Untuk display
  String get sektorRegu => '$sektor - Regu $regu';
  bool get isKomandan => jabatan.contains('Komandan');
}

class AbsensiRecord {
  final String id;
  final String userId;
  final String nama;
  final String sektor;
  final String regu;
  final DateTime tanggal;
  final String session; // Pagi, Malam, Pulang
  final DateTime waktuAbsen;
  final String lokasi; // GPS coordinates
  final String? foto; // Foto selfie saat absen
  final String status; // Hadir, Terlambat, Izin, Sakit, Alpha
  final String? keterangan;

  AbsensiRecord({
    required this.id,
    required this.userId,
    required this.nama,
    required this.sektor,
    required this.regu,
    required this.tanggal,
    required this.session,
    required this.waktuAbsen,
    required this.lokasi,
    this.foto,
    required this.status,
    this.keterangan,
  });

  bool get isOnTime {
    final hour = waktuAbsen.hour;
    if (session == 'Pagi') {
      return hour >= 7 && hour < 8;
    } else if (session == 'Malam') {
      return hour >= 19 && hour < 20;
    }
    return true; // Pulang tidak ada batasan
  }
}

class IzinRequest {
  final String id;
  final String userId;
  final String nama;
  final String sektor;
  final String regu;
  final DateTime tanggalMulai;
  final DateTime tanggalSelesai;
  final String jenis; // Izin, Sakit, Cuti
  final String alasan;
  final String? dokumen; // Surat dokter, dll
  final String status; // Pending, Approved, Rejected
  final DateTime createdAt;

  IzinRequest({
    required this.id,
    required this.userId,
    required this.nama,
    required this.sektor,
    required this.regu,
    required this.tanggalMulai,
    required this.tanggalSelesai,
    required this.jenis,
    required this.alasan,
    this.dokumen,
    required this.status,
    required this.createdAt,
  });
}
