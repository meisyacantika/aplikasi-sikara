import 'package:flutter/material.dart';

class ProfilMitraPage extends StatefulWidget {
  const ProfilMitraPage({super.key});

  @override
  State<ProfilMitraPage> createState() => _ProfilMitraPageState();
}

class _ProfilMitraPageState extends State<ProfilMitraPage> {
  bool notifAktif = true;

  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color surface = Color(0xFFF1FCF3);
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color textColor = Color(0xFF141E18);
  static const Color textMuted = Color(0xFF43493D);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color errorText = Color(0xFF93000A);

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
              color: primaryContainer.withOpacity(0.05),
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
            activeColor: Colors.white,
            activeTrackColor: primaryContainer,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFDAE5DC),
          ),
        ],
      ),
    );
  }

  Widget bottomItem({
    required IconData icon,
    required String label,
    bool active = false,
    String? badge,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap ?? () => showMessage('Menu $label dipilih'),
        child: SizedBox(
          height: 56,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  if (active)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: secondaryContainer,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(icon, size: 20, color: primary),
                    )
                  else
                    Icon(icon, size: 24, color: textMuted),
                  if (badge != null)
                    Positioned(
                      top: -5,
                      right: -8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: active ? FontWeight.bold : FontWeight.w500,
                  color: active ? primary : textMuted,
                ),
              ),
            ],
          ),
        ),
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
            Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                boxShadow: [
                  BoxShadow(
                    color: primaryContainer.withOpacity(0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: surfaceContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.compost, color: primary, size: 23),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: secondaryContainer,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.circle, size: 8, color: secondary),
                        SizedBox(width: 5),
                        Text(
                          'Siap Angkut',
                          style: TextStyle(
                            color: secondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => showMessage('Tidak ada notifikasi baru'),
                    icon: const Icon(
                      Icons.notifications_none,
                      color: textMuted,
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: surfaceContainer,
                    child: Icon(Icons.person, color: primary, size: 20),
                  ),
                ],
              ),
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
                            color: primaryContainer.withOpacity(0.07),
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
                                  Icons.compost,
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
                            color: primaryContainer.withOpacity(0.05),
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
                                    showMessage('Fitur logout belum terhubung');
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

            // BOTTOM NAVIGATION
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.97),
                boxShadow: [
                  BoxShadow(
                    color: primaryContainer.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  bottomItem(icon: Icons.home, label: 'Beranda'),
                  bottomItem(
                    icon: Icons.assignment,
                    label: 'Permintaan',
                    badge: '4',
                  ),
                  bottomItem(icon: Icons.event_available, label: 'Jadwal'),
                  bottomItem(
                    icon: Icons.account_balance_wallet,
                    label: 'Saldo',
                  ),
                  bottomItem(
                    icon: Icons.storefront,
                    label: 'Profil',
                    active: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
