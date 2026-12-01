import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/enums/user_role.dart';
import 'package:flutter_orgaflow/models/user_profile.dart';
import 'package:flutter_orgaflow/services/auth_service.dart';
import 'package:flutter_orgaflow/services/division_service.dart';
import 'package:flutter_orgaflow/widgets/role_badge.dart';

class FakeAuthService implements AuthService {
  @override
  Stream<User?> get authStateChanges => Stream.value(null);

  @override
  User? get currentUser => null;

  @override
  Future<UserProfile> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    throw const AuthServiceException('Simulasi error login.');
  }

  @override
  Future<UserProfile> registerUser({
    required String nama,
    required String email,
    required String password,
    String? nim,
    String? noWa,
    required UserRole role,
    String? divisiId,
    String? suratTugasUrl,
  }) async {
    throw const AuthServiceException('Simulasi error register.');
  }

  @override
  Future<bool> isEmailRegistered(String email) async {
    return true;
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {}

  @override
  Future<UserProfile> updateUserProfile({
    required String uid,
    required String nama,
    required String email,
    String? noWa,
  }) async {
    return UserProfile(
      uid: uid,
      nama: nama,
      email: email,
      noWa: noWa,
      role: UserRole.anggota,
      statusAkun: 'aktif',
    );
  }

  @override
  Future<void> changePassword({required String newPassword}) async {}

  @override
  Future<void> signOut() async {}
}

class FakeDivisionNameLoader implements DivisionNameLoader {
  final Object? error;

  FakeDivisionNameLoader({this.error});

  @override
  Future<String?> getDivisionName(String divisionId) async {
    if (error != null) {
      throw error!;
    }
    if (divisionId == 'psdm') {
      return 'Divisi Pengembangan Sumber Daya Mahasiswa';
    }
    if (divisionId == 'divisi_media_dan_informasi') {
      return 'Divisi Media dan Informasi';
    }
    return null;
  }
}

void main() {
  group('Widget UI & Dashboard Tests', () {
    testWidgets('RoleBadge menampilkan PENGURUS dan ANGGOTA dengan benar', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                RoleBadge(role: UserRole.ketua, showSpecificRole: true),
                RoleBadge(role: UserRole.anggota),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Pengurus'), findsOneWidget);
      expect(find.text('Ketua'), findsOneWidget);
      expect(find.text('Anggota'), findsOneWidget);
    });
  });
}
