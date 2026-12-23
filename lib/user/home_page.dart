import 'package:flutter/material.dart';

import 'widgets/home_widgets.dart';

/// Halaman Beranda SIKARA.
/// Bottom navigation tidak dibuat di sini karena sebaiknya dikelola
/// oleh MainScreen agar bisa dipakai bersama halaman Peta, Setor, Poin, dan Profil.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primary = HomeColors.primary;
  static const Color primaryContainer = HomeColors.primaryContainer;
  static const Color secondary = HomeColors.secondary;
  static const Color secondaryContainer = HomeColors.secondaryContainer;
  static const Color surface = HomeColors.surface;
  static const Color surfaceContainer = HomeColors.surfaceContainer;
  static const Color surfaceLow = HomeColors.surfaceLow;
  static const Color textColor = HomeColors.textColor;
  static const Color muted = HomeColors.muted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: const [
            HomeHeader(),
            SizedBox(height: 20),
            HomeGreetingSection(),
            SizedBox(height: 20),
            EcoPointCard(),
            SizedBox(height: 20),
            HomeQuickActions(),
            SizedBox(height: 20),
            GalunganBanner(),
            SizedBox(height: 20),
            NearestDropPointCard(),
            SizedBox(height: 20),
            RecentActivityCard(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
