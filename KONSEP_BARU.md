# 💡 Konsep Baru - Absensi Mandiri per Anggota

## 🎯 Perubahan Konsep

### ❌ Konsep Lama (Manual oleh Admin)
- Admin harus input absen manual untuk 250 orang
- 3x sehari untuk 7 sektor = 21x input per hari
- Rawan error dan memakan waktu
- Admin kewalahan

### ✅ Konsep Baru (Self-Service)
- **Setiap anggota absen sendiri** dari HP masing-masing
- Login berdasarkan **NRP** (Nomor Registrasi Pokok)
- Otomatis tercatat sektor dan regu
- Admin hanya monitoring dan approve izin

## 📱 Aplikasi Mobile (Flutter) - Untuk Anggota

### Fitur Utama:
1. **Login dengan NRP**
   - NRP sebagai username
   - Password personal
   - Auto-detect sektor & regu

2. **Absen Mandiri 3x Sehari**
   - Absen Pagi (07:00-08:00)
   - Absen Malam (19:00-20:00)
   - Absen Pulang (sesuai shift)
   - Validasi GPS lokasi
   - Foto selfie (opsional)

3. **Dashboard Personal**
   - Status absen hari ini
   - Jadwal shift pribadi
   - Riwayat absensi
   - Statistik kehadiran

4. **Ajukan Izin/Sakit**
   - Form pengajuan izin
   - Upload surat dokter (jika sakit)
   - Status approval real-time

5. **Notifikasi**
   - Reminder absen
   - Approval izin
   - Perubahan jadwal shift

## 💻 Web Admin Dashboard - Untuk Admin/Komandan

### Fitur Utama:
1. **Monitoring Real-time**
   - Dashboard 7 sektor
   - Status kehadiran per regu
   - Alert keterlambatan
   - Statistik keseluruhan

2. **Manage Anggota**
   - Tambah/edit/hapus anggota
   - Assign sektor & regu
   - Reset password
   - Upload foto profil

3. **Manage Shift**
   - Atur jadwal shift
   - Rotasi regu
   - Kalender shift

4. **Approval Izin**
   - List pengajuan izin
   - Approve/reject
   - Lihat dokumen pendukung

5. **Laporan**
   - Laporan harian/mingguan/bulanan
   - Export ke Excel/PDF
   - Grafik statistik
   - Analisis kehadiran

## 🔄 Flow Absensi Baru

### 1. Anggota Login
```
Anggota buka app → Login dengan NRP → 
Masuk ke dashboard personal
```

### 2. Absen Pagi (07:00-08:00)
```
Anggota klik "Absen Pagi" → 
Validasi waktu & lokasi GPS → 
Ambil foto selfie (opsional) → 
Submit → Tersimpan di database
```

### 3. Absen Malam (19:00-20:00)
```
Sama seperti absen pagi
```

### 4. Absen Pulang
```
Anggota klik "Absen Pulang" → 
Submit → Tersimpan
```

### 5. Ajukan Izin
```
Anggota klik "Ajukan Izin" → 
Pilih jenis (Izin/Sakit/Cuti) → 
Isi form & upload dokumen → 
Submit → Menunggu approval admin
```

### 6. Admin Monitoring
```
Admin buka web dashboard → 
Lihat real-time siapa yang sudah/belum absen → 
Approve/reject izin → 
Generate laporan
```

## 🎨 Perubahan UI/UX

### Halaman Login (Baru)
- Input NRP
- Input Password
- Button Login
- Link "Lupa Password"

### Dashboard Personal (Berubah Total)
- Header: "Halo, [Nama]" + Sektor & Regu
- Card: Status Absen Hari Ini (Pagi/Malam/Pulang)
- Card: Jadwal Shift Pribadi
- Menu Cepat: Riwayat, Ajukan Izin, Jadwal, Laporan
- FAB: Tombol Absen Besar

### Bottom Navigation
- Beranda (Dashboard personal)
- Riwayat (Riwayat absensi pribadi)
- Jadwal (Jadwal shift pribadi)
- Profil (Data pribadi & settings)

## 📊 Data yang Ditampilkan

### Untuk Anggota (Mobile):
- **Personal Data**:
  - Nama, NRP, Sektor, Regu
  - Foto profil
  - Jabatan

- **Absensi Hari Ini**:
  - Status Pagi: ✅ Sudah / ❌ Belum
  - Status Malam: ✅ Sudah / ❌ Belum
  - Status Pulang: ✅ Sudah / ❌ Belum

- **Shift Pribadi**:
  - Regu: A/B/C
  - Jam Masuk: 07:00 / 19:00
  - Jam Pulang: 19:00 / 07:00

- **Statistik Personal**:
  - Kehadiran bulan ini: 95%
  - Total hadir: 28 hari
  - Total izin: 1 hari
  - Total sakit: 1 hari

### Untuk Admin (Web):
- **Dashboard Overview**:
  - Total personel: 250
  - Hadir hari ini: 238 (95.2%)
  - Izin: 8 (3.2%)
  - Sakit: 4 (1.6%)

- **Per Sektor**:
  - Sektor Pusat: 36/36 (100%)
  - Sektor Utara: 33/36 (92%)
  - dst...

- **Per Regu**:
  - Regu A: Status, Jumlah hadir
  - Regu B: Status, Jumlah hadir
  - Regu C: Status, Jumlah hadir

## 🔐 Keamanan & Validasi

### Validasi Absen:
1. **Waktu**: Hanya bisa absen pada jam yang ditentukan
2. **Lokasi**: GPS harus di area kantor/pos damkar
3. **Duplikasi**: Tidak bisa absen 2x untuk session yang sama
4. **Shift**: Hanya bisa absen sesuai shift yang dijadwalkan

### Keamanan:
1. **Authentication**: Login dengan NRP & password
2. **Authorization**: Anggota hanya lihat data pribadi
3. **Encryption**: Data sensitif dienkripsi
4. **Session**: Auto logout setelah 24 jam

## 📱 Demo Login

### Anggota Biasa:
```
NRP: 12345
Password: 12345
Sektor: Sektor Pusat
Regu: A
Jabatan: Anggota
```

### Komandan Regu:
```
NRP: 12346
Password: 12346
Sektor: Sektor Utara
Regu: B
Jabatan: Komandan Regu
```

## 🚀 Roadmap Implementasi

### Phase 1 - MVP (Minimum Viable Product)
- [x] Login screen
- [x] Dashboard personal
- [x] Absen mandiri (demo)
- [ ] Validasi waktu
- [ ] Validasi GPS
- [ ] Simpan ke database

### Phase 2 - Core Features
- [ ] Riwayat absensi personal
- [ ] Ajukan izin/sakit
- [ ] Upload dokumen
- [ ] Notifikasi push
- [ ] Jadwal shift personal

### Phase 3 - Admin Web Dashboard
- [ ] Login admin
- [ ] Dashboard monitoring
- [ ] Manage anggota
- [ ] Approve/reject izin
- [ ] Generate laporan

### Phase 4 - Advanced Features
- [ ] QR Code scanning
- [ ] Face recognition
- [ ] Fingerprint
- [ ] Offline mode
- [ ] Export laporan
- [ ] Grafik statistik

## 💡 Keuntungan Konsep Baru

### Untuk Anggota:
✅ Lebih mudah - absen dari HP sendiri  
✅ Lebih cepat - tidak perlu antri  
✅ Transparan - lihat riwayat sendiri  
✅ Fleksibel - bisa absen dari mana saja (dalam radius)  

### Untuk Admin:
✅ Tidak perlu input manual 750x per hari (250 x 3)  
✅ Data real-time otomatis  
✅ Fokus ke monitoring & approval  
✅ Laporan otomatis ter-generate  

### Untuk Organisasi:
✅ Efisiensi waktu & tenaga  
✅ Akurasi data lebih tinggi  
✅ Audit trail lengkap  
✅ Paperless - ramah lingkungan  

## 📝 Catatan Penting

1. **Backend API** diperlukan untuk:
   - Authentication
   - Simpan data absensi
   - Validasi GPS
   - Push notification
   - Generate laporan

2. **Web Admin Dashboard** akan dibuat terpisah:
   - Teknologi: React/Vue/Next.js
   - Akses: Hanya untuk admin/komandan
   - Fitur: Monitoring & management

3. **Database** yang dibutuhkan:
   - Users (anggota)
   - Absensi records
   - Izin requests
   - Shift schedules
   - Sectors & Regus

## 🎯 Next Steps

1. ✅ Update UI mobile untuk personal dashboard
2. ✅ Tambah login screen
3. ⏳ Implementasi backend API
4. ⏳ Integrasi GPS & camera
5. ⏳ Buat web admin dashboard
6. ⏳ Testing & deployment

---

**Status**: ✅ Konsep UI Complete  
**Next**: Backend API Development  
**Last Updated**: 12 Februari 2026
