# 📋 Kasus Absensi Damkar - Spesifikasi Detail

## 📊 Overview Sistem

### Data Personel
- **Total Anggota**: 250 personel
- **Jumlah Sektor**: 7 sektor operasional
- **Regu per Sektor**: 3 regu (A, B, C)
- **Personel per Sektor**: ~36 personel (250 ÷ 7)
- **Personel per Regu**: ~12 personel (36 ÷ 3)

### Jadwal Absensi
Sistem absensi dilakukan **3 kali sehari**:

1. **Absen Pagi** (07:00 - 08:00)
   - Untuk shift pagi
   - Absen masuk shift pagi

2. **Absen Malam** (19:00 - 20:00)
   - Untuk shift malam
   - Absen masuk shift malam

3. **Absen Pulang** (Sesuai shift)
   - Absen keluar/pulang shift
   - Waktu menyesuaikan shift masing-masing

## 🗺️ Struktur 7 Sektor

### 1. Sektor Pusat
- **Lokasi**: Jakarta Pusat
- **Icon**: 🚒 local_fire_department
- **Total Personel**: 36
- **Regu A**: 12 personel - Standby
- **Regu B**: 12 personel - On-Duty
- **Regu C**: 12 personel - Off

### 2. Sektor Utara
- **Lokasi**: Tanjung Priok
- **Icon**: 🏢 apartment
- **Total Personel**: 36
- **Regu A**: 12 personel - Off
- **Regu B**: 12 personel - On-Duty
- **Regu C**: 12 personel - Standby

### 3. Sektor Selatan
- **Lokasi**: Kebayoran
- **Icon**: 📍 location_on
- **Total Personel**: 36
- **Regu A**: 12 personel - Standby
- **Regu B**: 12 personel - Off
- **Regu C**: 12 personel - On-Duty

### 4. Sektor Barat
- **Lokasi**: Cengkareng
- **Icon**: 🧭 explore
- **Total Personel**: 36
- **Regu A**: 12 personel - On-Duty
- **Regu B**: 12 personel - Standby
- **Regu C**: 12 personel - Off

### 5. Sektor Timur
- **Lokasi**: Jatinegara
- **Icon**: 🎯 near_me
- **Total Personel**: 35
- **Regu A**: 12 personel - Off
- **Regu B**: 12 personel - On-Duty
- **Regu C**: 11 personel - Standby

### 6. Sektor Kepulauan
- **Lokasi**: Kepulauan Seribu
- **Icon**: ⛵ sailing
- **Total Personel**: 35
- **Regu A**: 12 personel - Standby
- **Regu B**: 11 personel - Off
- **Regu C**: 12 personel - On-Duty

### 7. Sektor Bandara
- **Lokasi**: Soekarno-Hatta
- **Icon**: ✈️ flight
- **Total Personel**: 36
- **Regu A**: 12 personel - On-Duty
- **Regu B**: 12 personel - Standby
- **Regu C**: 12 personel - Off

## 📅 Status Regu

### On-Duty (Bertugas)
- Sedang aktif bertugas
- Siap siaga untuk operasi
- Wajib hadir 100%
- Color: 🟢 Green (#15803D)

### Standby (Siaga)
- Dalam kondisi siaga
- Bisa dipanggil sewaktu-waktu
- Wajib hadir
- Color: ⚪ Gray (#4B5563)

### Off (Libur)
- Sedang tidak bertugas
- Tidak wajib hadir
- Istirahat
- Color: ⚫ Light Gray (#9CA3AF)

## 📊 Statistik Kehadiran

### Data Saat Ini (Dummy)
```
Total Personel: 250
Hadir: 238 (95.2%)
Izin: 8 (3.2%)
Sakit: 4 (1.6%)
Total Tidak Hadir: 12 (4.8%)
```

### Breakdown per Sektor
```
Sektor Pusat:     36/36 (100%) - Lengkap
Sektor Utara:     33/36 (92%)  - 3 Orang (2 izin, 1 sakit)
Sektor Selatan:   35/36 (97%)  - 1 Orang (1 izin)
Sektor Barat:     34/36 (94%)  - 2 Orang (1 izin, 1 sakit)
Sektor Timur:     33/35 (94%)  - 2 Orang (2 izin)
Sektor Kepulauan: 33/35 (94%)  - 2 Orang (1 izin, 1 sakit)
Sektor Bandara:   34/36 (94%)  - 2 Orang (1 izin, 1 sakit)
```

## 🔄 Rotasi Shift

### Pola Rotasi (Contoh)
```
Minggu 1:
- Regu A: Pagi (07:00-19:00)
- Regu B: Malam (19:00-07:00)
- Regu C: Off

Minggu 2:
- Regu A: Off
- Regu B: Pagi (07:00-19:00)
- Regu C: Malam (19:00-07:00)

Minggu 3:
- Regu A: Malam (19:00-07:00)
- Regu B: Off
- Regu C: Pagi (07:00-19:00)
```

## 📱 Fitur Absensi (Roadmap)

### Phase 1 - Basic Absensi
- [ ] Absen manual (button)
- [ ] Validasi waktu absen
- [ ] Validasi lokasi (GPS)
- [ ] Riwayat absensi personal
- [ ] Status kehadiran real-time

### Phase 2 - Advanced Absensi
- [ ] QR Code scanning
- [ ] Face recognition
- [ ] Fingerprint (jika device support)
- [ ] Foto selfie saat absen
- [ ] Keterangan izin/sakit

### Phase 3 - Reporting
- [ ] Laporan harian
- [ ] Laporan mingguan
- [ ] Laporan bulanan
- [ ] Export ke Excel/PDF
- [ ] Grafik statistik

### Phase 4 - Admin Features
- [ ] Approve/reject izin
- [ ] Manage shift schedule
- [ ] Manage personel
- [ ] Push notification reminder
- [ ] Alert keterlambatan

## 🗄️ Data Model

### AttendanceData
```dart
{
  totalPersonel: 250,
  hadir: 238,
  izin: 8,
  sakit: 4,
  lastUpdate: "19:42 WIB",
  session: "Malam" // Pagi, Malam, Pulang
}
```

### SectorData
```dart
{
  name: "Sektor Pusat",
  location: "Jakarta Pusat",
  icon: "local_fire_department",
  totalPersonel: 36,
  hadir: 36,
  izin: 0,
  sakit: 0,
  reguA: ReguStatus,
  reguB: ReguStatus,
  reguC: ReguStatus
}
```

### ReguStatus
```dart
{
  name: "A",
  status: "On-Duty", // Standby, On-Duty, Off
  totalPersonel: 12,
  hadir: 12
}
```

### ShiftData
```dart
{
  regu: "B",
  jamMulai: "19:00",
  jamSelesai: "07:00",
  session: "Malam" // Pagi, Malam
}
```

## 🔐 Business Rules

### Absensi Rules
1. Absen hanya bisa dilakukan pada waktu yang ditentukan
2. Absen harus sesuai dengan shift yang dijadwalkan
3. Lokasi absen harus di area yang valid (GPS)
4. Satu personel hanya bisa absen 1x per session
5. Izin/sakit harus diajukan sebelum shift dimulai

### Kehadiran Rules
1. Status On-Duty wajib hadir 100%
2. Status Standby wajib hadir
3. Status Off tidak wajib hadir
4. Keterlambatan > 15 menit = terlambat
5. Tidak absen = tidak hadir (kecuali ada izin)

### Shift Rules
1. Shift pagi: 07:00 - 19:00 (12 jam)
2. Shift malam: 19:00 - 07:00 (12 jam)
3. Rotasi shift setiap minggu
4. Minimal 1 regu On-Duty per sektor
5. Maksimal 1 regu Off per sektor

## 📈 Metrics & KPI

### Target Kehadiran
- **Excellent**: ≥ 95% hadir
- **Good**: 90-94% hadir
- **Fair**: 85-89% hadir
- **Poor**: < 85% hadir

### Alert Thresholds
- **Warning**: Kehadiran < 90%
- **Critical**: Kehadiran < 85%
- **Emergency**: Kehadiran < 80%

## 🔄 Integration Points

### Backend API Endpoints (Future)
```
POST   /api/absen/masuk        - Absen masuk
POST   /api/absen/pulang       - Absen pulang
GET    /api/absen/riwayat      - Riwayat absensi
GET    /api/kehadiran/today    - Kehadiran hari ini
GET    /api/sektor/all         - Data semua sektor
GET    /api/shift/current      - Shift saat ini
POST   /api/izin/submit        - Ajukan izin
GET    /api/laporan/daily      - Laporan harian
```

## 📝 Notes

- Data saat ini adalah dummy/static
- Siap untuk integrasi dengan backend
- Model data sudah sesuai dengan kasus
- UI sudah menampilkan 7 sektor dengan 3 regu
- Fitur absensi akan dikembangkan di phase selanjutnya

---

**Status**: ✅ Data Model Complete  
**Next**: Backend Integration & Absensi Features  
**Last Updated**: 12 Februari 2026
