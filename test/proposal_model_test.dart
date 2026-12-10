import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/models/proposal.dart';

void main() {
  group('ProposalStatus.fromFirestore', () {
    test('mem-parsing semua status resmi dengan benar', () {
      expect(ProposalStatus.fromFirestore('draft'), ProposalStatus.draft);
      expect(ProposalStatus.fromFirestore('menunggu'), ProposalStatus.menunggu);
      expect(
        ProposalStatus.fromFirestore('disetujui'),
        ProposalStatus.disetujui,
      );
      expect(ProposalStatus.fromFirestore('ditolak'), ProposalStatus.ditolak);
      expect(ProposalStatus.fromFirestore('revisi'), ProposalStatus.revisi);
    });

    test('fallback ke menunggu jika null atau tidak dikenal', () {
      expect(ProposalStatus.fromFirestore(null), ProposalStatus.menunggu);
      expect(ProposalStatus.fromFirestore('unknown'), ProposalStatus.menunggu);
    });
  });

  group('ProposalType.fromFirestore', () {
    test('mem-parsing semua jenis pengajuan dengan benar', () {
      expect(ProposalType.fromFirestore('kegiatan'), ProposalType.kegiatan);
      expect(ProposalType.fromFirestore('dana'), ProposalType.dana);
      expect(ProposalType.fromFirestore('surat'), ProposalType.surat);
      expect(ProposalType.fromFirestore('fasilitas'), ProposalType.fasilitas);
      expect(ProposalType.fromFirestore('lainnya'), ProposalType.lainnya);
    });

    test('fallback ke kegiatan jika null atau tidak dikenal', () {
      expect(ProposalType.fromFirestore(null), ProposalType.kegiatan);
      expect(ProposalType.fromFirestore('invalid'), ProposalType.kegiatan);
    });
  });
}
