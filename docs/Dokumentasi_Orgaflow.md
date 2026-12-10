# 📅 Aplikasi Agenda & Absensi Organisasi

Aplikasi mobile Android untuk mengelola **agenda kegiatan** dan **kehadiran peserta** di sebuah organisasi. Dibangun dengan **Flutter (Dart)** dan **Firebase**.

> ✏️ Ganti judul di atas dengan nama aplikasimu, dan lengkapi bagian bertanda `[ISI]`.

---

## ✨ Fitur Utama

### Untuk semua pengguna
- **Daftar agenda** dengan filter: *Mendatang*, *Selesai*, dan *Semua* (lengkap dengan jumlah agenda di tiap tab).
- **Detail agenda**: judul, kategori / penanggung jawab, deskripsi, waktu pelaksanaan, dan lokasi.
- **Status otomatis** pada tiap agenda (misalnya penanda agenda yang sudah lewat).
- **Agenda online**: kartu tautan meeting (Zoom / Google Meet) dengan tombol **Salin** dan dialog **Tata Tertib Rapat**.
- **Link absensi** (Google Form) yang bisa disalin langsung dari kartu agenda.
- **Pull to refresh** dan tampilan *real-time* (data agenda diperbarui otomatis lewat stream).

### Khusus Sekretaris
- **Tambah agenda** lewat tombol `+` (modal *bottom sheet*).
- **Edit & hapus agenda** lewat menu titik tiga di kartu agenda.
- **Pilih tipe agenda**: *Tatap Muka* atau *Daring*.
  - Agenda daring **wajib** menyertakan link meeting.
  - Link absensi bersifat opsional.
- **Kelola kehadiran peserta**: input & rekap status per peserta dengan satu ketukan.
  - `H` = Hadir
  - `I` = Izin
  - `S` = Sakit
  - `A` = Alpha
  - Ada fitur **cari peserta** berdasarkan nama atau NIM.

---

## 🧩 Modul Aplikasi

Aplikasi terdiri dari beberapa modul (folder `lib/screens/`):

| Modul | Keterangan |
| --- | --- |
| `auth` | Login & autentikasi pengguna |
| `dashboard` | Beranda aplikasi |
| `agenda` | Jadwal kegiatan & rapat (dijelaskan di atas) |
| `attendance` | Kehadiran |
| `announcement` | Pengumuman |
| `approval` | Persetujuan |
| `finance` | Keuangan |
| `monitoring` | Monitoring |
| `notifications` | Notifikasi |
| `tasks` | Tugas |
| `users` | Manajemen pengguna |
| `profile` | Profil pengguna |

---

## 🧰 Teknologi

| Bagian | Teknologi |
| --- | --- |
| Framework | Flutter |
| Bahasa | Dart |
| Autentikasi | Firebase Authentication |
| Backend / Database | Firebase `[ISI: Cloud Firestore / Realtime Database]` |
| Platform target | Android |
| Editor | Visual Studio Code |
| Testing | Android Emulator |

---

## 🗂️ Struktur Folder

```
lib/
├── core/
│   └── theme/
│       └── app_theme.dart            # Warna & tema aplikasi
├── enums/
│   └── user_role.dart                # Peran pengguna (misal: sekretaris)
├── models/
│   ├── agenda.dart                   # Model data agenda
│   ├── attendance_record.dart        # Model catatan kehadiran
│   └── user_profile.dart             # Model profil pengguna
├── screens/                          # Halaman per modul
│   ├── agenda/
│   │   ├── agenda_page.dart          # Halaman utama agenda
│   │   └── widgets/
│   │       ├── add_edit_agenda_modal.dart     # Form tambah / edit agenda
│   │       ├── manage_attendance_sheet.dart   # Sheet kelola kehadiran
│   │       └── online_meeting_box.dart        # Kartu tautan meeting online
│   ├── announcement/                 # Pengumuman
│   ├── approval/                     # Persetujuan
│   ├── attendance/                   # Kehadiran
│   ├── auth/                         # Login & autentikasi
│   ├── dashboard/                    # Beranda
│   ├── finance/                      # Keuangan
│   ├── monitoring/                   # Monitoring
│   ├── notifications/                # Notifikasi
│   ├── profile/                      # Profil pengguna
│   ├── tasks/                        # Tugas
│   └── users/                        # Manajemen pengguna
├── services/
│   ├── agenda_service.dart           # CRUD & stream agenda
│   └── attendance_service.dart       # Kelola status kehadiran
├── widgets/
│   └── app_toast.dart                # Snackbar / toast kustom
├── firebase_options.dart             # Konfigurasi Firebase (auto-generate)
└── main.dart                         # Titik masuk aplikasi
```

---

## 👥 Peran Pengguna

| Peran | Hak akses |
| --- | --- |
| **Sekretaris** | Buat, edit, hapus agenda + kelola kehadiran peserta |
| **Pengurus lainnya** `[ISI]` | Melihat agenda, menyalin link meeting & absensi |

---

## 🚀 Cara Menjalankan

### Prasyarat
- [Flutter SDK](https://docs.flutter.dev/get-started/install) terpasang
- Android Studio (untuk Android SDK & emulator) atau perangkat Android fisik
- Visual Studio Code dengan ekstensi **Flutter** dan **Dart**
- Proyek Firebase yang sudah dibuat

### Langkah-langkah

1. **Clone repositori**
   ```bash
   git clone [ISI: URL repositori]
   cd [ISI: nama folder proyek]
   ```

2. **Install dependensi**
   ```bash
   flutter pub get
   ```

3. **Hubungkan Firebase**
   - Buat proyek di [Firebase Console](https://console.firebase.google.com/).
   - Tambahkan aplikasi Android, lalu unduh `google-services.json`.
   - Letakkan di `android/app/google-services.json`.
   - Aktifkan **Authentication** dan database yang dipakai.

4. **Jalankan emulator Android**, lalu:
   ```bash
   flutter run
   ```

> 💡 Setelah menambah package baru atau mengubah konfigurasi native, lakukan **stop lalu run ulang penuh**, bukan hot reload.

---

## 🔐 Catatan Keamanan

- **Jangan** commit `google-services.json`, API key, atau kredensial lain ke repositori publik.
- Atur **Firestore / Database Rules** supaya hanya peran yang berhak (misalnya sekretaris) yang boleh menulis data agenda dan kehadiran.

---

## 🐞 Troubleshooting

| Masalah | Solusi |
| --- | --- |
| Tombol **Publikasikan** tidak bereaksi | Pastikan logika simpan di `_handleSubmit()` tidak terjebak di dalam blok `if` yang salah, dan cek Debug Console |
| Gagal menyimpan agenda | Cek Firebase Rules dan koneksi internet emulator |
| Plugin tidak terbaca setelah tambah package | Stop aplikasi, lalu `flutter run` ulang |

---

## 🗺️ Rencana Pengembangan

- [ ] Input waktu selesai agenda
- [ ] Notifikasi pengingat agenda
- [ ] Ekspor rekap kehadiran
- [ ] `[ISI: fitur lain]`

---

## 👤 Pengembang

- **Nama:** `[ISI]`
- **Kontak:** `[ISI]`

---

## 📄 Lisensi

`[ISI: misalnya MIT / Hak cipta organisasi]`