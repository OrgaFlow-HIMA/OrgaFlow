import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../models/user_profile.dart';
import '../../services/auth_service.dart';
import '../../services/user_service.dart';
import '../dashboard/dashboard_page.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'welcome_screen.dart';

class AuthGate extends StatefulWidget {
  final AuthService? authService;
  final UserService? userService;

  const AuthGate({super.key, this.authService, this.userService});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final AuthService _authService;
  late final UserService _userService;

  UserProfile? _cachedProfile;
  bool _isLoadingProfile = false;
  bool _showWelcome = true;
  bool _showRegister = false;
  bool _isJustRegistered = false;
  String? _sessionErrorMessage;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _userService = widget.userService ?? UserService();
  }

  Future<void> _loadProfileForUser(User user) async {
    setState(() {
      _isLoadingProfile = true;
      _sessionErrorMessage = null;
    });

    try {
      debugPrint(
        '[OrgaFlow AuthGate] Memeriksa profil untuk UID: ${user.uid} (${user.email})',
      );

      // Jalankan proses load profile DAN delay secara bersamaan
      final results = await Future.wait([
        _userService.getUserProfile(user.uid, email: user.email),
        Future.delayed(
          const Duration(milliseconds: 1500),
        ), // Delay minimal 1.5 detik
      ]);

      final profile = results[0] as UserProfile?;

      if (!mounted) return;

      if (profile == null) {
        debugPrint('[OrgaFlow AuthGate] Profil tidak ditemukan di Firestore!');
        final errorMsg =
            'Akun ${user.email} berhasil login ke Auth, namun data profil belum dibuat di Firestore '
            '(collection: "users", Document ID: "${user.uid}"). Pastikan Document ID sama dengan User UID ini.';
        await _authService.signOut();
        if (mounted) {
          setState(() {
            _cachedProfile = null;
            _sessionErrorMessage = errorMsg;
          });
        }
        return;
      }

      if (!profile.isActive) {
        debugPrint(
          '[OrgaFlow AuthGate] Akun nonaktif/pending: ${profile.statusAkun}',
        );
        final isPending = profile.isPending;
        final errorMsg = isPending
            ? 'Akun Anda (${profile.email}) sedang menunggu persetujuan dari Sekretaris. Anda akan dapat masuk setelah akun diverifikasi.'
            : profile.isRejected
            ? 'Pendaftaran akun Anda ditolak oleh Sekretaris${profile.catatanPersetujuan != null ? ': ${profile.catatanPersetujuan}' : '.'}'
            : 'Akun Anda sedang tidak aktif (${profile.statusAkun}). Silakan hubungi pengurus.';
        await _authService.signOut();
        if (mounted) {
          setState(() {
            _cachedProfile = null;
            _isJustRegistered = false;
            _sessionErrorMessage = errorMsg;
          });
        }
        return;
      }

      debugPrint(
        '[OrgaFlow AuthGate] Profil valid! Role: ${profile.role.label}',
      );
      if (mounted) {
        setState(() {
          _cachedProfile = profile;
          _isJustRegistered = false;
          _showWelcome = false;
        });
      }
    } on InvalidRoleException catch (e) {
      debugPrint('[OrgaFlow AuthGate] InvalidRoleException: $e');
      await _authService.signOut();
      if (mounted) {
        setState(() {
          _cachedProfile = null;
          _sessionErrorMessage =
              'Role akun tidak valid. Hubungi pengurus HIMA TI.';
        });
      }
    } catch (e) {
      debugPrint('[OrgaFlow AuthGate] Error saat load profile: $e');
      final errorClean = e.toString().replaceFirst('Exception: ', '');
      await _authService.signOut();
      if (mounted) {
        setState(() {
          _cachedProfile = null;
          _sessionErrorMessage = errorClean;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingProfile = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        // Tampilkan RegisterScreen jika mode register aktif
        if (_showRegister) {
          return RegisterScreen(
            key: const ValueKey('register_screen_active'),
            authService: _authService,
            onBackToLogin: () {
              setState(() {
                _showRegister = false;
                _sessionErrorMessage = null;
              });
            },
            onRegisterSuccess: () {
              _sessionErrorMessage = null;
            },
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            _cachedProfile == null &&
            _showWelcome) {
          return _buildLoadingScreen();
        }

        final user = snapshot.data;

        if (user == null) {
          _cachedProfile = null;

          if (_showWelcome) {
            return WelcomeScreen(
              key: const ValueKey('welcome_screen'),
              onContinue: () => setState(() => _showWelcome = false),
            );
          }

          return LoginScreen(
            key: const ValueKey('login_screen'),
            authService: _authService,
            initialErrorMessage: _sessionErrorMessage,
            onBack: () {
              setState(() {
                _showWelcome = true;
                _sessionErrorMessage = null;
                _isJustRegistered = false;
              });
            },
            onNavigateToRegister: () {
              setState(() {
                _showRegister = true;
                _sessionErrorMessage = null;
                _isJustRegistered = false;
              });
            },
            onLoginSuccess: (profile) {
              setState(() {
                _cachedProfile = profile;
                _sessionErrorMessage = null;
                _isJustRegistered = false;
              });
            },
          );
        }

        // Pengguna login, tapi profil belum dimuat
        if (_cachedProfile == null || _cachedProfile!.uid != user.uid) {
          if (!_isLoadingProfile) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _loadProfileForUser(user);
            });
          }

          if (_isJustRegistered) {
            return LoginScreen(
              key: const ValueKey('login_screen_after_register'),
              authService: _authService,
              initialErrorMessage: _sessionErrorMessage,
              onBack: () {
                setState(() {
                  _showWelcome = true;
                  _sessionErrorMessage = null;
                  _isJustRegistered = false;
                });
              },
              onNavigateToRegister: () {
                setState(() {
                  _showRegister = true;
                  _sessionErrorMessage = null;
                  _isJustRegistered = false;
                });
              },
              onLoginSuccess: (profile) {
                setState(() {
                  _cachedProfile = profile;
                  _sessionErrorMessage = null;
                  _isJustRegistered = false;
                });
              },
            );
          }

          return _buildLoadingScreen(key: const ValueKey('loading_screen'));
        }

        final profile = _cachedProfile!;

        return DashboardPage(
          key: const ValueKey('dashboard_page'),
          profile: profile,
          authService: _authService,
        );
      },
    );
  }

  Widget _buildLoadingScreen({Key? key}) {
    return Scaffold(
      key: key,
      backgroundColor: AppTheme.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFDCE7FF), Color(0xFFEDF2FF), Colors.white],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ===== LOGO TANPA BACKGROUND (Transparan) =====
                Image.asset(
                  'assets/images/logo-ogf.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback icon jika gambar tidak ditemukan
                    return const Icon(
                      Icons.hub_rounded,
                      size: 80,
                      color: AppTheme.primaryBlue,
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ===== JUDUL APLIKASI (GAMBAR DARI ASSETS) =====
                Image.asset(
                  'assets/images/logo-textogf.png',
                  height: 32, // Sesuaikan tinggi agar proporsional
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback ke teks jika gambar tidak ditemukan
                    return const Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.6,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  'Sistem Informasi Organisasi HIMA TI',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 40),

                // ===== INDIKATOR LOADING TIPIS =====
                const SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.primaryBlue,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Menyiapkan akun Anda...',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                // ===== KOTAK ERROR (JIKA ADA) =====
                if (_sessionErrorMessage != null) ...[
                  const SizedBox(height: 32),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.errorBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppTheme.error.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          color: AppTheme.error,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _sessionErrorMessage!,
                            style: const TextStyle(
                              color: AppTheme.error,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
