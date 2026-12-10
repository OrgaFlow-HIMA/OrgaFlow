# OrgaFlow — Project Overview

## Ringkasan Proyek
OrgaFlow adalah aplikasi manajemen organisasi berbasis Flutter untuk membantu pengelolaan aktivitas organisasi secara terpusat. Aplikasi ini dirancang untuk mendukung alur kerja kepengurusan dan anggota, mulai dari pengelolaan kegiatan, tugas, kehadiran, keuangan, hingga pengumuman dan notifikasi.

## Fitur Utama
- **Autentikasi & Akun:** Login, registrasi, pengelolaan profil, serta manajemen peran/persetujuan pengguna.
- **Dashboard & Monitoring:** Tampilan ringkasan aktivitas utama serta pemantauan progres per divisi.
- **Agenda & Absensi:** Pengelolaan jadwal kegiatan, kehadiran peserta, dan sesi pertemuan/rapat.
- **Tugas & Persetujuan:** Pembuatan tugas, delegasi, pengumpulan hasil, detail tugas, serta alur persetujuan atau pengajuan proposal.
- **Keuangan, Pengumuman & Notifikasi:** Pencatatan/verifikasi transaksi keuangan, penyampaian pengumuman, serta pemberitahuan status aktivitas.

## Struktur Folder Utama
- `lib/` — Kode utama aplikasi Flutter (`core`, `enums`, `models`, `services`, `widgets`, dan `screens`).
- `database/` — File basis data pendukung (`db_orgaflow.sql`).
- `design/` — Aset atau file rancangan antarmuka pengguna (UI).
- `docs/` — Dokumentasi proyek dan catatan pengembangan.

## Catatan Pengembangan
- Pengembangan fitur dan perbaikan UI dilakukan secara bertahap per *branch* sebelum digabungkan ke *branch* utama.
- Utilitas UI bersama (seperti helper *snackbar*/notifikasi dan komponen *widget* umum) digunakan agar tampilan antarmuka tetap konsisten antarhalaman.
-  Dokumentasi proyek pada folder `docs/` diperbarui secara berkala agar selaras dengan struktur fitur terbaru aplikasi.
