import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/models/agenda.dart';

void main() {
  group('Agenda properties & statusTag', () {
    test('isOnline bernilai true hanya untuk tipe online (case-insensitive)', () {
      final onlineAgenda = Agenda(
        id: 'a1',
        judul: 'Rapat Koordinasi',
        deskripsi: 'Bahas proker',
        kategori: 'Rapat',
        tipe: '  ONLINE ',
        lokasi: 'Zoom',
        tanggalWaktu: DateTime.now().add(const Duration(days: 2)),
        createdBy: 'u1',
      );
      final offlineAgenda = Agenda(
        id: 'a2',
        judul: 'Kumpul Divisi',
        deskripsi: '',
        kategori: 'Internal',
        tipe: 'offline',
        lokasi: 'Ruang Rapat',
        tanggalWaktu: DateTime.now().add(const Duration(days: 2)),
        createdBy: 'u1',
      );

      expect(onlineAgenda.isOnline, isTrue);
      expect(offlineAgenda.isOnline, isFalse);
    });

    test('statusTag mengembalikan "Selesai" dan isPast true jika sudah lewat', () {
      final pastAgenda = Agenda(
        id: 'a3',
        judul: 'Rapat Lama',
        deskripsi: '',
        kategori: 'Rapat',
        tipe: 'offline',
        lokasi: 'Aula',
        tanggalWaktu: DateTime.now().subtract(const Duration(days: 2)),
        selesaiWaktu: DateTime.now().subtract(const Duration(days: 2)),
        createdBy: 'u1',
      );

      expect(pastAgenda.isPast, isTrue);
      expect(pastAgenda.statusTag, 'Selesai');
      expect(pastAgenda.isStatusDanger, isFalse);
    });

    test('statusTag mengembalikan "Mendatang" untuk agenda > 1 hari ke depan', () {
      final futureAgenda = Agenda(
        id: 'a4',
        judul: 'Workshop Flutter',
        deskripsi: '',
        kategori: 'Acara',
        tipe: 'offline',
        lokasi: 'Lab Komputer',
        tanggalWaktu: DateTime.now().add(const Duration(days: 5)),
        createdBy: 'u1',
      );

      expect(futureAgenda.isPast, isFalse);
      expect(futureAgenda.statusTag, 'Mendatang');
      expect(futureAgenda.isStatusDanger, isFalse);
    });

    test('formattedDateTime memformat tanggal dan jam dengan benar', () {
      final agenda = Agenda(
        id: 'a5',
        judul: 'Rapat',
        deskripsi: '',
        kategori: 'Rapat',
        tipe: 'offline',
        lokasi: 'Kampus',
        tanggalWaktu: DateTime(2026, 5, 14, 9, 5),
        selesaiWaktu: DateTime(2026, 5, 14, 11, 30),
        createdBy: 'u1',
      );

      expect(agenda.formattedDateTime, '14 Mei 2026 • 09:05 - 11:30 WIB');
    });
  });
}
