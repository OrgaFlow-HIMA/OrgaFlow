import 'package:flutter/material.dart';
import 'package:flutter_orgaflow/core/theme/app_theme.dart';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onContinue;

  const WelcomeScreen({super.key, required this.onContinue});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int currentStep = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'image': 'assets/images/illustration1_welcome.webp',
      'title': 'Kelola Organisasi\nJadi Lebih Mudah',
      'description': 'Bangun kolaborasi, kelola anggota, dan koordinasikan kegiatan organisasi dalam satu aplikasi.',
    },
    {
      'image': 'assets/images/illustration2_welcome.webp',
      'title': 'Setiap Tugas,\nTerpantau dengan Jelas',
      'description': 'Atur tugas, pantau progres, dan pastikan setiap program kerja berjalan sesuai rencana bersama seluruh divisi.',
    },
    {
      'image': 'assets/images/illustration3_welcome.webp',
      'title': 'Organisasi Transparan\n dan Terhubung',
      'description': 'Satukan informasi, agenda, dan keuangan organisasi agar setiap anggota dapat berkontribusi dan mengikuti perkembangan bersama.',
    },
  ];

  void nextStep() {
    if (currentStep < onboardingData.length - 1) {
      setState(() {
        currentStep++;
      });
    } else {
      widget.onContinue();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color topBackgroundColor = const Color(0xFFE5E5FA);
    final data = onboardingData[currentStep];

    return Scaffold(
      backgroundColor: topBackgroundColor,
      body: Stack(
        children: [
          // ILUSTRASI
          Positioned.fill(
            bottom: MediaQuery.of(context).size.height * 0.4,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Transform.scale(
                key: ValueKey(data['image']),
                scale: 1.1,
                child: Image.asset(
                  data['image']!,
                  fit: BoxFit.cover,
                  alignment: const Alignment(0.0, -0.2),
                ),
              ),
            ),
          ),

          // BUTTON KEMBALI
          if (currentStep > 0)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 20,
              child: Material(
                color: Colors.white.withOpacity(0.85),
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      currentStep--;
                    });
                  },
                  customBorder: const CircleBorder(),
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.chevron_left,
                      size: 28,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ),
              ),
            ),

          // CONTAINER BAWAH
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                  vertical: 24.0,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // DOT INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(onboardingData.length, (index) {
                        final bool isActive = currentStep == index;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: isActive ? 24 : 8,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppTheme.primaryBlue
                                : const Color(0xFFD6D9E5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 28),

                    // TITLE & DESCRIPTION
                    SizedBox(
                      height: 170,
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          child: Column(
                            key: ValueKey(currentStep),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                data['title']!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1A1A),
                                  height: 1.2,
                                ),
                              ),

                              const SizedBox(height: 16),

                              Text(
                                data['description']!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: nextStep,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryBlue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          currentStep == onboardingData.length - 1
                              ? 'Mulai Sekarang'
                              : 'Lanjutkan',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
