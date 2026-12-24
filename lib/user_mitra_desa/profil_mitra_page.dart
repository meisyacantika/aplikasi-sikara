import 'package:flutter/material.dart';

import 'beranda_mitra_page.dart';
import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';
import 'widgets/mitra_header.dart';

class ProfilMitraPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final MitraSessionState? mitraState;

  const ProfilMitraPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.mitraState,
  });

  @override
  State<ProfilMitraPage> createState() => _ProfilMitraPageState();
}

class _ProfilMitraPageState extends State<ProfilMitraPage> {
  bool notifAktif = true;

  static const Color primary = MitraColors.primary;
  static const Color primaryContainer = MitraColors.primaryContainer;
  static const Color secondary = MitraColors.secondary;
  static const Color secondaryContainer = MitraColors.secondaryContainer;
  static const Color surface = MitraColors.surface;
  static const Color surfaceLow = MitraColors.surfaceLow;
  static const Color surfaceContainer = MitraColors.surfaceContainer;
  static const Color textColor = MitraColors.onSurface;
  static const Color textMuted = MitraColors.muted;
  static const Color errorContainer = MitraColors.errorContainer;
  static const Color errorText = MitraColors.errorText;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 4) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaMitraPage(initialTab: index)),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: primaryContainer,
      ),
    );
  }

  Widget settingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () => showMessage('$title dipilih'),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: surfaceContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: textMuted),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: textMuted, size: 22),
          ],
        ),
      ),
    );
  }

  Widget statisticCard({
    required String value,
    required String label,
    bool showStar = false,
    Color valueColor = primary,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: primaryContainer.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: valueColor,
                  ),
                ),
                if (showStar) ...[
                  const SizedBox(width: 3),
                  const Icon(Icons.star, size: 18, color: secondary),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget notificationSetting() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications_active,
              color: primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notifikasi Order & Jadwal',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  notifAktif ? 'Aktif untuk order baru' : 'Notifikasi dijeda',
                  style: TextStyle(
                    fontSize: 12,
                    color: notifAktif ? secondary : textMuted,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: notifAktif,
            onChanged: (value) {
              setState(() {
                notifAktif = value;
              });
            },
            activeThumbColor: Colors.white,
            activeTrackColor: primaryContainer,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFDAE5DC),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // HEADER
            MitraHeaderBar(
              leadingIcon: Icons.eco,
              isOperationalActive: widget.mitraState?.isOpActive ?? true,
              showNotificationDot: false,
              onNotificationTap: () => showMessage('Tidak ada notifikasi baru'),
              onProfileTap: () => _handleTabTap(4),
            ),

            // CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // INFORMASI MITRA
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: primaryContainer.withValues(alpha: 0.07),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: surfaceContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.eco,
                                  color: primary,
                                  size: 30,
                                ),
                              ),
                              const SizedBox(width: 14),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'TPS3R Lestari Mandiri Ubud',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        height: 1.3,
                                        color: textColor,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: secondaryContainer,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(30),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.verified,
                                              color: secondary,
                                              size: 14,
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              'Mitra Terverifikasi',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: secondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // DETAIL USAHA
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: surfaceLow,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.person,
                                      color: secondary,
                                      size: 18,
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'I Ketut Sudirga, S.T.',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.local_shipping,
                                      color: secondary,
                                      size: 18,
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        '3 Unit Truk • Cakupan: Ubud, Sukawati, Blahbatuh',
                                        style: TextStyle(
                                          fontSize: 12,
                                          height: 1.4,
                                          color: textMuted,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // STATISTIK
                    Row(
                      children: [
                        statisticCard(
                          value: '4.9',
                          label: 'Rating',
                          showStar: true,
                        ),
                        const SizedBox(width: 8),
                        statisticCard(value: '142', label: 'Ritase'),
                        const SizedBox(width: 8),
                        statisticCard(
                          value: '98%',
                          label: 'Tepat Waktu',
                          valueColor: secondary,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // PENGATURAN
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 10),
                      child: Text(
                        'PENGATURAN & LAYANAN',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: textMuted,
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: primaryContainer.withValues(alpha: 0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          settingItem(
                            icon: Icons.local_shipping,
                            title: 'Informasi Usaha & Armada',
                            subtitle: 'Kelola unit truk & wilayah layanan',
                          ),
                          settingItem(
                            icon: Icons.account_balance,
                            title: 'Rekening Bank Pencairan',
                            subtitle: 'BPD Bali •••• 4821',
                          ),
                          notificationSetting(),
                          settingItem(
                            icon: Icons.support_agent,
                            title: 'Pusat Bantuan & Kontak Desa Adat',
                            subtitle: 'Layanan dukungan mitra 24/7',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // KELUAR
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Keluar dari Akun?'),
                              content: const Text(
                                'Apakah Anda yakin ingin keluar dari akun?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.of(
                                      this.context,
                                    ).pushNamedAndRemoveUntil(
                                      '/login',
                                      (route) => false,
                                    );
                                  },
                                  child: const Text(
                                    'Keluar',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.logout, size: 20),
                        label: const Text(
                          'Keluar dari Akun',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: errorContainer,
                          foregroundColor: errorText,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Center(
                      child: Text(
                        'SIKARA Mitra v2.4.0 • Tri Hita Karana',
                        style: TextStyle(fontSize: 11, color: textMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? MitraBottomNavBar(selectedIndex: 4, onTap: _handleTabTap)
          : null,
    );
  }
}
