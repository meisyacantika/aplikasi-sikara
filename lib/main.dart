import 'package:flutter/material.dart';

import 'auth/login_page.dart';
import 'auth/splash_screen.dart';
import 'user_admin_desa/dashboard_admin.dart';
import 'user_admin_desa/profil_admin.dart';
import 'user_mitra_desa/beranda_mitra_page.dart';
import 'user_mitra_desa/detail_penjemputan.dart';
import 'user_warga_desa/beranda_krama_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SikaraApp());
}

class SikaraApp extends StatelessWidget {
  const SikaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIKARA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF274D16),
          primary: const Color(0xFF274D16),
          secondary: const Color(0xFF4C8A2C),
          tertiary: const Color(0xFFEBF5E7),
          onSurface: const Color(0xFF1F2923),
          surface: const Color(0xFFF3F8F1),
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginPage(),
        '/dashboard-admin': (context) => const DashboardAdminPage(),
        '/profil-admin': (context) => const ProfilAdminPage(),
        '/beranda-krama': (context) => const BerandaKramaPage(),
        '/beranda-mitra': (context) => const BerandaMitraPage(),
        '/detail-penjemputan': (context) => const DetailPenjemputanPage(),
      },
    );
  }
}
