import 'package:flutter/material.dart';

/// Palet warna halaman Profil Admin Desa.
class AdminProfileColors {
  AdminProfileColors._();

  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color background = Color(0xFFF1FCF3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color outline = Color(0xFF73796C);
  static const Color textColor = Color(0xFF141E18);
  static const Color textSecondary = Color(0xFF43493D);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const String fontFamily = 'PlusJakartaSans';
}

BoxDecoration adminProfileCardDecoration() {
  return BoxDecoration(
    color: AdminProfileColors.surface,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: const Color(0x14274D16)),
    boxShadow: const [
      BoxShadow(
        color: Color(0x14274D16),
        blurRadius: 16,
        offset: Offset(0, 4),
      ),
      BoxShadow(
        color: Color(0x0A274D16),
        blurRadius: 6,
        offset: Offset(0, 2),
      ),
    ],
  );
}

class AdminProfileCard extends StatelessWidget {
  const AdminProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: adminProfileCardDecoration(),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AdminProfileColors.surfaceLow,
                  border: Border.all(color: const Color(0xFFC1F0A7), width: 2),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBnYsGsMG1TwcWGw0p9lfNek_cKAfE6edGwZCbPqX_-pbCc07B9hxDFsaREwQ0ojjtgx2rNtZllqO6FVUjUALApHYfRJ1iqmfL8C9XzeX_OFqLVy9_pg9gkEA8ONFTJ2YwMMDYAMST6-xTcVRcTwP-f73ImL_uA0NMByKDzOmd6bWAq8DdkwJXYvfr5_ApwafsMFxQSXyJpQjhVJLzsOiqKVGpKtepN3pSdWXovuOw',
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 96,
                        height: 96,
                        color: AdminProfileColors.surfaceContainer,
                        child: const Icon(
                          Icons.person,
                          size: 50,
                          color: AdminProfileColors.primary,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AdminProfileColors.primaryContainer,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AdminProfileColors.surface,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.verified,
                    color: Colors.white,
                    size: 17,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'I Made Suardana',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AdminProfileColors.fontFamily,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AdminProfileColors.textColor,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AdminProfileColors.surfaceLow,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.eco, color: AdminProfileColors.primary, size: 15),
                SizedBox(width: 6),
                Text(
                  'Kelian Dinas • Admin Terverifikasi',
                  style: TextStyle(
                    fontFamily: AdminProfileColors.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AdminProfileColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x66C3C9BA))),
            ),
            child: const Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
                      color: AdminProfileColors.secondary,
                      size: 17,
                    ),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Banjar Taman, Desa Adat Ubud',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: AdminProfileColors.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AdminProfileColors.textColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'ID Admin: ADM-UBD-014',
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
        ],
      ),
    );
  }
}

class AdminStatisticsRow extends StatelessWidget {
  const AdminStatisticsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _StatCard(value: '142', label: 'Warga Aktif'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(value: '1.850 kg', label: 'Terkumpul Bulan Ini'),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(value: '12', label: 'Ritase Selesai'),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 16),
      decoration: adminProfileCardDecoration(),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: AdminProfileColors.fontFamily,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AdminProfileColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AdminProfileColors.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AdminProfileColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class AdminSettingsMenu extends StatelessWidget {
  final ValueChanged<String> onMenuTap;

  const AdminSettingsMenu({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: adminProfileCardDecoration(),
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.compost,
            title: 'Data Banjar & Titik Kumpul',
            subtitle: 'Kelola depo sampah organik',
            onTap: () => onMenuTap('Membuka Data Banjar & Titik Kumpul...'),
          ),
          const _MenuDivider(),
          _MenuItem(
            icon: Icons.qr_code_2,
            title: 'Rekening Kas Banjar (QRIS)',
            subtitle: 'Bank BPD Bali •••• 1904',
            onTap: () => onMenuTap('Membuka Rekening Kas Banjar (QRIS)...'),
          ),
          const _MenuDivider(),
          _MenuItem(
            icon: Icons.support_agent,
            title: 'Pusat Bantuan & Kontak TPS3R',
            subtitle: 'Layanan dukungan 24/7',
            onTap: () => onMenuTap('Membuka Pusat Bantuan & Kontak TPS3R...'),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AdminProfileColors.surfaceLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AdminProfileColors.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: AdminProfileColors.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AdminProfileColors.textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontFamily: AdminProfileColors.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AdminProfileColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AdminProfileColors.outline,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: Color(0x66C3C9BA),
      indent: 16,
      endIndent: 16,
    );
  }
}

class AdminLogoutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AdminLogoutButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(
          Icons.logout,
          size: 20,
          color: AdminProfileColors.onErrorContainer,
        ),
        label: const Text(
          'Keluar dari Akun',
          style: TextStyle(
            fontFamily: AdminProfileColors.fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AdminProfileColors.onErrorContainer,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AdminProfileColors.errorContainer,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
