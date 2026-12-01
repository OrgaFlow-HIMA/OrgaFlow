import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/core/utils/division_helper.dart';

void main() {
  group('DivisionHelper.getShortName', () {
    test('mengembalikan "-" untuk null atau string kosong', () {
      expect(DivisionHelper.getShortName(null), '-');
      expect(DivisionHelper.getShortName(''), '-');
      expect(DivisionHelper.getShortName('   '), '-');
    });

    test('mengembalikan nama pendek resmi untuk Ristek dan variasinya', () {
      expect(DivisionHelper.getShortName('ristek'), 'Ristek');
      expect(DivisionHelper.getShortName('Riset dan Teknologi'), 'Ristek');
      expect(DivisionHelper.getShortName('IPTEK'), 'Ristek');
    });

    test('mengembalikan nama pendek resmi untuk Medkom dan variasinya', () {
      expect(DivisionHelper.getShortName('medkom'), 'Medkom');
      expect(DivisionHelper.getShortName('Media & Komunikasi'), 'Medkom');
      expect(DivisionHelper.getShortName('Multimedia Kreatif'), 'Medkom');
    });

    test('mengembalikan nama pendek resmi untuk PSDM dan variasinya', () {
      expect(DivisionHelper.getShortName('psdm'), 'PSDM');
      expect(DivisionHelper.getShortName('Pengembangan Sumber Daya'), 'PSDM');
      expect(DivisionHelper.getShortName('Kaderisasi'), 'PSDM');
    });

    test('mengembalikan uppercase jika panjang <= 6 dan tidak dikenal', () {
      expect(DivisionHelper.getShortName('humas'), 'HUMAS');
      expect(DivisionHelper.getShortName('Divisi Khusus'), 'Divisi Khusus');
    });
  });

  group('DivisionHelper.getFullName', () {
    test('mengembalikan pesan default untuk null atau kosong', () {
      expect(DivisionHelper.getFullName(null), 'Divisi belum ditentukan');
      expect(DivisionHelper.getFullName('  '), 'Divisi belum ditentukan');
    });

    test('mengembalikan nama panjang resmi untuk 3 divisi utama', () {
      expect(
        DivisionHelper.getFullName('ristek'),
        'Divisi Riset & Teknologi (Ristek)',
      );
      expect(
        DivisionHelper.getFullName('medkom'),
        'Divisi Media & Komunikasi (Medkom)',
      );
      expect(
        DivisionHelper.getFullName('psdm'),
        'Divisi Pengembangan Sumber Daya Mahasiswa (PSDM)',
      );
    });

    test('menambahkan awalan "Divisi " jika belum ada pada input custom', () {
      expect(DivisionHelper.getFullName('Humas'), 'Divisi Humas');
      expect(DivisionHelper.getFullName('Divisi Humas'), 'Divisi Humas');
    });
  });
}
