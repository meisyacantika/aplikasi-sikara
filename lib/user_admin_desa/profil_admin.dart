import 'package:flutter/material.dart';

import '../core/widgets/sikara_ui.dart';
import 'widgets/profil/profil_admin_widgets.dart';

class ProfilAdminPage extends StatelessWidget {
  const ProfilAdminPage({super.key});

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari Akun'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            },
            child: const Text(
              'Keluar',
              style: TextStyle(color: AdminProfileColors.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminProfileColors.background,
      appBar: AppBar(
        backgroundColor: AdminProfileColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AdminProfileColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profil Admin Desa',
          style: TextStyle(
            fontFamily: AdminProfileColors.fontFamily,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AdminProfileColors.textColor,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AdminProfileCard(),
              const SizedBox(height: 20),
              const AdminStatisticsRow(),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.only(left: 4, bottom: 12),
                child: Text(
                  'Pengaturan & Layanan',
                  style: TextStyle(
                    fontFamily: AdminProfileColors.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AdminProfileColors.textSecondary,
                  ),
                ),
              ),
              AdminSettingsMenu(
                onMenuTap: (message) => showSikaraSnackBar(context, message),
              ),
              const SizedBox(height: 20),
              AdminLogoutButton(onPressed: () => _confirmLogout(context)),
              const SizedBox(height: 20),
              const Text(
                'SIKARA Admin v2.4.0 • Tri Hita Karana',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AdminProfileColors.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AdminProfileColors.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
