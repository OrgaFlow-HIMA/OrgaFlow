# Panduan Mantap Role-Based Access Control (RBAC) & Alur Sistem OrgaFlow

Dokumen ini merangkum pembagian hak akses tujuh peran resmi organisasi HIMA TI serta alur pengujian fungsional pada aplikasi **OrgaFlow**.

## 1. Alur Autentikasi & Verifikasi Akun (`AuthGate`)
1. **Registrasi:** Pengguna baru mendaftar melalui `RegisterScreen` dan otomatis tersimpan di koleksi `users` pada Cloud Firestore dengan status `pending`.
2. **Validasi Pintu Masuk:** `AuthGate` memantau sesi `FirebaseAuth` dan memeriksa flag `isActive` pada profil pengguna. Akun berstatus `pending` atau `rejected` otomatis diarahkan keluar (`signOut`) hingga disetujui oleh Sekretaris.
3. **Navigasi Dinamis:** Setelah aktif, `DashboardPage` menyusun bilah navigasi bawah (`CustomBottomNavBar`) secara otomatis sesuai peran (`UserRole`).

## 2. Matriks Hak Akses Pengguna (7 Role Resmi)

| Peran (`UserRole`) | Kelompok | Menu Navigasi Utama | Wewenang Utama |
| :--- | :--- | :--- | :--- |
| **Dekan** | Pengurus | Beranda, Agenda, Keuangan, Persetujuan | Meninjau dan menyetujui/menolak proposal kegiatan. |
| **Ketua** | Pengurus | Beranda, Agenda, Keuangan, Persetujuan | Memantau ringkasan organisasi dan menyetujui proposal kegiatan. |
| **Wakil Ketua** | Pengurus | Beranda, Monitoring, Agenda, Keuangan | Memantau progres kinerja dan penyelesaian tugas tiap divisi. |
| **Sekretaris** | Pengurus | Beranda, Tugas, Agenda, Keuangan, Pengguna | Memverifikasi pendaftaran akun anggota baru (`Approve`/`Reject`). |
| **Bendahara** | Pengurus | Beranda, Tugas, Agenda, Keuangan | Mencatat kas, memverifikasi pembayaran QRIS, dan ekspor laporan PDF. |
| **Kepala Divisi** | Pengurus | Beranda, Tugas, Agenda, Keuangan | Membuat dan mendelegasikan tugas ke anggota serta mengajukan proposal. |
| **Anggota** | Anggota | Beranda, Tugas, Agenda, Keuangan | Mengerjakan dan mengumpulkan bukti tugas, absensi agenda, dan bayar kas QRIS. |

## 3. Skenario Pengujian Utama (Demo Checklist)
- **Alur Akun Baru:** Register akun Anggota → Login sebagai Sekretaris → Buka tab **Pengguna** → Setujui akun → Login ulang sebagai Anggota.
- **Alur Tugas:** Login sebagai Kepala Divisi → Buat dan delegasikan tugas → Login sebagai Anggota → Unggah bukti penyelesaian tugas (Cloudinary).
- **Alur Proposal:** Ajukan proposal kegiatan → Login sebagai Ketua dan Dekan → Buka tab **Persetujuan** → Tinjau dan setujui proposal.
- **Alur Keuangan:** Buat tagihan kas sebagai Bendahara → Bayar via QRIS sebagai Anggota → Verifikasi pembayaran dan cetak laporan PDF.
