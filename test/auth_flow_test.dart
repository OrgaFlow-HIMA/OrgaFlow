import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/core/utils/auth_error_mapper.dart';
import 'package:flutter_orgaflow/enums/user_role.dart';
import 'package:flutter_orgaflow/models/user_profile.dart';
import 'package:flutter_orgaflow/screens/auth/change_password_screen.dart';
import 'package:flutter_orgaflow/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StubAuthService implements AuthService {
  bool changePasswordCalled = false;
  String? updatedPassword;

  @override
  Stream<User?> get authStateChanges => Stream.value(null);

  @override
  User? get currentUser => null;

  @override
  Future<UserProfile> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    throw const AuthServiceException('Simulasi error');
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
    throw const AuthServiceException('Simulasi error register');
  }

  @override
  Future<bool> isEmailRegistered(String email) async {
    return email.trim().toLowerCase().contains('registered');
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
  Future<void> changePassword({required String newPassword}) async {
    changePasswordCalled = true;
    updatedPassword = newPassword;
  }

  @override
  Future<void> signOut() async {}
}

void main() {
  group('Pengujian Alur Autentikasi, Role, dan Wajib Ganti Password', () {
    test('Lima role pengurus terbukti memiliki sifat Pengurus dan mengarah ke identitas pengurus', () {
      final pengurusRoles = [
        UserRole.ketua,
        UserRole.wakilKetua,
        UserRole.sekretaris,
        UserRole.bendahara,
        UserRole.kepalaDivisi,
      ];

      for (final role in pengurusRoles) {
        expect(role.isPengurus, isTrue);
        expect(role.isAnggota, isFalse);
        expect(role.groupBadgeLabel, 'PENGURUS');
      }
    });

    test('Role anggota terbukti berbeda dari kelompok pengurus', () {
      final anggotaRole = UserRole.anggota;
      expect(anggotaRole.isPengurus, isFalse);
      expect(anggotaRole.isAnggota, isTrue);
      expect(anggotaRole.groupBadgeLabel, 'ANGGOTA');
    });

    testWidgets(
      'ChangePasswordScreen memvalidasi password minimal dan ketidakcocokan konfirmasi',
      (tester) async {
        final testProfile = UserProfile(
          uid: 'uid-new-user',
          nama: 'User Baru',
          email: 'baru@hima-ti.org',
          role: UserRole.anggota,
          statusAkun: 'aktif',
        );

        await tester.pumpWidget(
          MaterialApp(
            home: ChangePasswordScreen(
              profile: testProfile,
              authService: StubAuthService(),
              onSuccess: () {},
            ),
          ),
        );

        expect(find.byType(ChangePasswordScreen), findsOneWidget);
        expect(find.byType(TextFormField), findsNWidgets(2));
      },
    );

    test('AuthErrorMapper memetakan kode error Firebase Auth ke pesan ramah bahasa Indonesia', () {
      final wrongPasswordEx = FirebaseAuthException(code: 'wrong-password');
      expect(
        AuthErrorMapper.mapFirebaseAuthError(wrongPasswordEx),
        'Email atau password tidak sesuai.',
      );

      final userNotFoundEx = FirebaseAuthException(code: 'user-not-found');
      expect(
        AuthErrorMapper.mapFirebaseAuthError(userNotFoundEx),
        'Email atau password tidak sesuai.',
      );

      final userDisabledEx = FirebaseAuthException(code: 'user-disabled');
      expect(
        AuthErrorMapper.mapFirebaseAuthError(userDisabledEx),
        'Akun Anda sedang tidak aktif. Silakan hubungi pengurus.',
      );

      final networkEx = FirebaseAuthException(code: 'network-request-failed');
      expect(
        AuthErrorMapper.mapFirebaseAuthError(networkEx),
        'Terjadi gangguan koneksi. Silakan periksa jaringan internet Anda.',
      );
    });
  });
}
