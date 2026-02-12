# 🏠 Konten Halaman Beranda

## ✅ Perubahan

### ❌ Dihapus:
- Menu Cepat (Riwayat, Ajukan Izin, Jadwal, Laporan)
  - Alasan: Redundant dengan bottom navigation

### ✅ Ditambahkan:
1. **Jadwal Hari Ini** - Timeline kegiatan
2. **Statistik Bulan Ini** - Performa kehadiran

## 📋 Struktur Beranda Baru

```
Header (Nama + Sektor/Regu)
  ↓
1. Card Absensi Hari Ini
   - Status Pagi ✅/❌
   - Status Malam ✅/❌
   - Status Pulang ✅/❌
  ↓
2. Card Shift Anda
   - Regu & Session
   - Jam Masuk - Jam Pulang
  ↓
3. Card Jadwal Hari Ini (BARU!)
   - Timeline kegiatan
   - Status done/pending
   - Lokasi kegiatan
  ↓
4. Card Statistik Bulan Ini (BARU!)
   - Progress bar kehadiran
   - Total hadir/izin/sakit
   - Motivasi message
  ↓
FAB "Absen"
```

## 🎯 Detail Konten Baru

### 1. Jadwal Hari Ini

**Tujuan**: Menampilkan agenda/kegiatan hari ini

**Konten**:
- Timeline dengan waktu
- Judul kegiatan
- Lokasi
- Status (done/pending)
- Progress counter (2/4)

**Contoh Data**:
```
07:00 - Apel Pagi (Lapangan Upacara) ✅
08:00 - Pemeriksaan Peralatan (Gudang Alat) ✅
10:00 - Latihan Rutin (Area Latihan) ⏳
14:00 - Briefing Shift Malam (Ruang Rapat) ⏳
```

**Visual**:
- Waktu di kiri
- Dot indicator (hijau = done, merah = pending)
- Card untuk setiap item
- Background berbeda (abu = done, merah muda = pending)
- Strikethrough untuk yang sudah done

**Benefit**:
- User tahu jadwal hari ini
- Tidak perlu buka halaman jadwal
- Quick glance di beranda

### 2. Statistik Bulan Ini

**Tujuan**: Menampilkan performa kehadiran personal

**Konten**:
- Progress bar kehadiran (%)
- Total hari hadir
- Total hari izin
- Total hari sakit
- Motivasi message

**Contoh Data**:
```
Tingkat Kehadiran: 95.2%
Hadir: 28 hari
Izin: 1 hari
Sakit: 1 hari
Message: "Kehadiran Anda sangat baik! Pertahankan 👍"
```

**Visual**:
- Progress bar dengan warna hijau
- 3 card stats dengan icon & warna berbeda:
  - Hadir: Hijau (#059669)
  - Izin: Orange (#F59E0B)
  - Sakit: Merah (#DC2626)
- Info box dengan motivasi

**Benefit**:
- User aware dengan performa sendiri
- Motivasi untuk maintain kehadiran
- Gamification element

## 🎨 Design System

### Jadwal Hari Ini

**Colors**:
```dart
Done:
  - Background: #F9FAFB (Gray)
  - Border: #E5E7EB
  - Dot: #059669 (Green)
  - Text: #6B7280 (Gray, strikethrough)

Pending:
  - Background: #FEF2F2 (Red tint)
  - Border: #FECACA
  - Dot: #DC2626 (Red)
  - Text: #111827 (Black)
```

**Layout**:
```
[Time] [Dot] [Card with title + location]
50px   12px  Flexible width
```

### Statistik Bulan Ini

**Colors**:
```dart
Hadir:  #059669 (Green) + #F0FDF4 (bg)
Izin:   #F59E0B (Orange) + #FEF3C7 (bg)
Sakit:  #DC2626 (Red) + #FEF2F2 (bg)
Info:   #0284C7 (Blue) + #F0F9FF (bg)
```

**Layout**:
```
[Title] [Badge Month]
[Progress Bar with %]
[3 Stats Cards in Row]
[Info Box]
```

## 📊 Data Source (Future)

### Jadwal Hari Ini
```dart
GET /api/schedule/today
Response: [
  {
    time: "07:00",
    title: "Apel Pagi",
    location: "Lapangan Upacara",
    isDone: true
  },
  ...
]
```

### Statistik Bulan Ini
```dart
GET /api/attendance/stats?month=2&year=2026
Response: {
  percentage: 95.2,
  hadir: 28,
  izin: 1,
  sakit: 1,
  totalDays: 30
}
```

## 💡 Keuntungan Konten Baru

### Untuk User:
✅ **Jadwal Hari Ini**:
- Tahu agenda tanpa buka halaman lain
- Reminder kegiatan
- Track progress kegiatan

✅ **Statistik Bulan Ini**:
- Aware dengan performa sendiri
- Motivasi untuk hadir
- Gamification (progress bar)

### Untuk Organisasi:
✅ **Jadwal Hari Ini**:
- Anggota lebih disiplin
- Tidak ada yang miss kegiatan
- Koordinasi lebih baik

✅ **Statistik Bulan Ini**:
- Transparansi data
- Self-monitoring
- Reduce admin workload

## 🎯 Bottom Navigation

Sekarang bottom nav lebih jelas fungsinya:

1. **🏠 Beranda**:
   - Absensi hari ini
   - Shift info
   - Jadwal hari ini
   - Statistik bulan ini

2. **📜 Riwayat**:
   - History absensi lengkap
   - Filter by date
   - Detail setiap absen

3. **📅 Jadwal**:
   - Kalender shift
   - Jadwal kegiatan lengkap
   - Rotasi regu

4. **👤 Profil**:
   - Data personal
   - Settings
   - Logout

## 🚀 Future Enhancements

### Jadwal Hari Ini:
- [ ] Notifikasi reminder 15 menit sebelum kegiatan
- [ ] Check-in untuk setiap kegiatan
- [ ] Tambah catatan per kegiatan
- [ ] Share jadwal ke team

### Statistik Bulan Ini:
- [ ] Grafik trend kehadiran
- [ ] Comparison dengan bulan lalu
- [ ] Ranking di sektor/regu
- [ ] Achievement badges
- [ ] Export report

## 📝 Dummy Data

### Jadwal Hari Ini:
```dart
[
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
]
```

### Statistik:
```dart
{
  'percentage': 95.2,
  'hadir': 28,
  'izin': 1,
  'sakit': 1,
  'month': 'Februari 2026',
  'message': 'Kehadiran Anda sangat baik! Pertahankan 👍'
}
```

---

**Status**: ✅ Konten Beranda Complete  
**Removed**: Menu Cepat (redundant)  
**Added**: Jadwal Hari Ini + Statistik Bulan Ini  
**Last Updated**: 12 Februari 2026
