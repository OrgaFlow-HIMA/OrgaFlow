# Dokumentasi Struktur Database & Layanan Cloud OrgaFlow

Dokumen ini merangkum struktur koleksi Cloud Firestore serta peran masing-masing layanan (services/) pada aplikasi **OrgaFlow**.

## 1. Struktur Koleksi Cloud Firestore
- **users**: Menyimpan data profil pengguna (uid, 
ama, email, 
im, ole, divisi, statusAkun, otoUrl).
- **	asks**: Menyimpan data tugas organisasi, delegasi anggota, tenggat waktu, status pengerjaan, serta tautan bukti pengumpulan.
- **gendas**: Menyimpan jadwal kegiatan maupun rapat luring dan daring (isOnline, meetingLink).
- **ttendances**: Mencatat rekapitulasi kehadiran peserta (Hadir, Izin, Sakit, Alpha) pada setiap agenda.
- **proposals**: Menyimpan pengajuan proposal kegiatan dari divisi beserta status persetujuan Ketua dan Dekan.
- **inances**: Mencatat pemasukan dan pengeluaran kas organisasi serta bukti pembayaran iuran QRIS.
- **nnouncements**: Menyimpan pengumuman resmi pengurus untuk seluruh anggota HIMA TI.
- **
otifications**: Menyimpan riwayat notifikasi aktivitas terbaru untuk masing-masing pengguna.

## 2. Integrasi Layanan Backend (lib/services/)
- **AuthService & UserService**: Menangani autentikasi Firebase Auth serta pembacaan dan verifikasi status akun pada Firestore.
- **TaskService, AgendaService, AttendanceService**: Mengelola operasi CRUD waktu nyata (Stream) untuk tugas, jadwal kegiatan, dan absensi rapat.
- **ProposalService**: Mengatur alur pengajuan dan persetujuan proposal berjenjang.
- **FinanceService & FinancePdfService**: Mengelola pencatatan transaksi kas, verifikasi pembayaran QRIS, dan ekspor laporan pertanggungjawaban ke format PDF.
- **CloudinaryService**: Menangani pengunggahan berkas gambar (foto profil, bukti pembayaran, dan lampiran tugas) ke penyimpanan cloud.
