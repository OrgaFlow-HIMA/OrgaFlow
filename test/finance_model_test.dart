import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/models/finance_transaction.dart';

void main() {
  group('FinancePayment status helpers', () {
    test('mengenali status lunas, menunggu_verifikasi, ditolak, belum_bayar', () {
      const lunas = FinancePayment(
        id: 'p1',
        userUid: 'u1',
        userNama: 'Budi',
        nominal: 25000,
        status: 'lunas',
      );
      const menunggu = FinancePayment(
        id: 'p2',
        userUid: 'u2',
        userNama: 'Ani',
        nominal: 25000,
        status: 'menunggu_verifikasi',
      );
      const ditolak = FinancePayment(
        id: 'p3',
        userUid: 'u3',
        userNama: 'Cici',
        nominal: 25000,
        status: 'ditolak',
      );
      const belum = FinancePayment(
        id: 'p4',
        userUid: 'u4',
        userNama: 'Dodi',
        nominal: 25000,
      );

      expect(lunas.isLunas, isTrue);
      expect(menunggu.isMenungguVerifikasi, isTrue);
      expect(ditolak.isDitolak, isTrue);
      expect(belum.isBelumBayar, isTrue);
    });

    test('toMap menyimpan field wajib dan opsional dengan benar', () {
      const payment = FinancePayment(
        id: 'p1',
        userUid: 'u1',
        userNama: 'Budi',
        userNim: '2024001',
        divisiId: 'ristek',
        nominal: 50000,
        status: 'lunas',
        metodeBayar: 'qris',
      );

      final map = payment.toMap();
      expect(map['user_uid'], 'u1');
      expect(map['user_nama'], 'Budi');
      expect(map['user_nim'], '2024001');
      expect(map['divisi_id'], 'ristek');
      expect(map['nominal'], 50000);
      expect(map['status'], 'lunas');
      expect(map['metode_bayar'], 'qris');
      expect(map.containsKey('bukti_transfer_url'), isFalse);
    });
  });
}
