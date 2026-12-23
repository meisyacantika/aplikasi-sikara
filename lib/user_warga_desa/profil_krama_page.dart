import 'package:flutter/material.dart';

import '../core/utils/formatters.dart';
import 'beranda_krama_page.dart';
import 'state/warga_state.dart';
import 'widgets/warga_bottom_nav.dart';

class ProfilKramaPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final WargaSessionState? wargaState;

  const ProfilKramaPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.wargaState,
  });

  @override
  State<ProfilKramaPage> createState() => _ProfilKramaPageState();
}

class _ProfilKramaPageState extends State<ProfilKramaPage> {
  static const Color primary = WargaColors.primary;
  static const Color primaryContainer = WargaColors.primaryContainer;
  static const Color secondary = WargaColors.secondary;
  static const Color secondaryContainer = WargaColors.secondaryContainer;
  static const Color surface = WargaColors.background;
  static const Color surfaceLow = WargaColors.surfaceLow;
  static const Color textColor = WargaColors.textColor;
  static const Color muted = WargaColors.outline;

  bool notificationEnabled = true;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 4) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaKramaPage(initialTab: index)),
    );
  }

  void showInfo(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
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
            _header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
                children: [
                  _profileCard(),
                  const SizedBox(height: 16),
                  _impactSection(),
                  const SizedBox(height: 16),
                  _badgesSection(),
                  const SizedBox(height: 16),
                  _programBanner(),
                  const SizedBox(height: 16),
                  _menuSection('AKUN SAYA', [
                    _menuItem(
                      Icons.location_on_outlined,
                      'Ubah Data Diri & Alamat Banjar',
                      subtitle: 'Jl. Sriwedari No. 14, Ubud',
                    ),
                    _menuItem(
                      Icons.receipt_long_outlined,
                      'Riwayat Setor & Penukaran Poin',
                      subtitle: '24 transaksi tercatat',
                      onTap: () => _handleTabTap(3),
                    ),
                    _menuItem(
                      Icons.groups_outlined,
                      'Keluarga / Anggota Rumah Tangga',
                      subtitle: '3 anggota tertaut',
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _menuSection('PENGATURAN APLIKASI', [
                    _notificationItem(),
                    _menuItem(
                      Icons.lock_reset,
                      'Keamanan & Kata Sandi',
                      subtitle: 'Terakhir diganti 3 bln lalu',
                    ),
                    _menuItem(
                      Icons.translate,
                      'Bahasa Aplikasi',
                      subtitle: 'Bahasa Indonesia • Basa Bali',
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _menuSection('BANTUAN & KEBIJAKAN BANJAR', [
                    _menuItem(
                      Icons.menu_book_outlined,
                      'Panduan & SOP Pemilahan Upakara',
                    ),
                    _menuItem(
                      Icons.support_agent,
                      'Hubungi Prajuru / Admin Banjar Taman',
                    ),
                    _menuItem(
                      Icons.info_outline,
                      'Tentang SIKARA',
                      subtitle: 'Versi 1.0.0 (Build 2026.04)',
                    ),
                    _menuItem(
                      Icons.gavel,
                      'Kebijakan Privasi & Pararem Banjar',
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _logoutButton(),
                  const SizedBox(height: 16),
                  const Text(
                    'SIKARA Bali • Menjaga Kesucian & Kebersihan Bali '
                    'Melalui Upakara Berkelanjutan',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, color: muted, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? WargaBottomNavBar(selectedIndex: 4, onTap: _handleTabTap)
          : null,
    );
  }

  // HEADER
  Widget _header() {
    return Container(
      color: surface,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '09:41',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Icon(Icons.signal_cellular_alt, size: 15),
                  SizedBox(width: 5),
                  Icon(Icons.wifi, size: 15),
                  SizedBox(width: 5),
                  Icon(Icons.battery_full, size: 17),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: secondaryContainer.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  backgroundColor: primaryContainer,
                  child: Text(
                    'M',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'SIKARA',
                          style: TextStyle(
                            color: primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: secondaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'KRAMA',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    const Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: secondary),
                        SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            'Desa Adat Ubud • Banjar Taman',
                            style: TextStyle(fontSize: 10, color: muted),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, size: 16),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Stack(
                children: [
                  IconButton(
                    onPressed: () =>
                        showInfo('Notifikasi', 'Belum ada notifikasi baru.'),
                    icon: const Icon(
                      Icons.notifications_none,
                      size: 25,
                      color: muted,
                    ),
                  ),
                  Positioned(
                    top: 7,
                    right: 7,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // PROFILE CARD
  Widget _profileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [primary, secondaryContainer],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
                child: const CircleAvatar(
                  backgroundColor: Color(0xFFDDEBD8),
                  child: Icon(Icons.person, size: 58, color: primary),
                ),
              ),
              Positioned(
                bottom: -7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.verified, size: 13, color: secondaryContainer),
                      SizedBox(width: 4),
                      Text(
                        'Krama Aktif',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Ni Putu Meisya Pradnya Dewi',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Krama Mula • Banjar Taman, Desa Adat Ubud',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 7,
            children: const [
              _ContactInfo(icon: Icons.phone, text: '+62 812-3456-7890'),
              _ContactInfo(
                icon: Icons.mail_outline,
                text: 'meisya.ubud@gmail.com',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => showInfo(
                  'Edit Profil',
                  'Fitur pengubahan data profil dapat ditambahkan di sini.',
                ),
                icon: const Icon(Icons.edit, size: 17),
                label: const Text('Edit Profil'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5F1E7),
                  foregroundColor: primary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 11,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              IconButton.filled(
                onPressed: () => showInfo(
                  'QR Krama Desa',
                  'QR Code anggota Krama akan ditampilkan di sini.',
                ),
                icon: const Icon(Icons.qr_code_2),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFFE5F1E7),
                  foregroundColor: primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // IMPACT STATISTICS
  Widget _impactSection() {
    final points = widget.wargaState?.currentPoints ?? 1250;
    final weight = widget.wargaState?.totalWeightKg ?? 64.5;
    final co2 = widget.wargaState?.co2ReducedKg ?? 128;

    return Row(
      children: [
        Expanded(
          child: _statCard(
            Icons.monetization_on,
            formatNumber(points),
            'Saldo Poin',
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard(
            Icons.compost,
            '$weight kg',
            'Limbah Dikelola',
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard(Icons.eco, '$co2 kg', 'Reduksi Emisi'),
        ),
      ],
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 5),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: secondaryContainer.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: secondary, size: 21),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 9, color: muted),
          ),
        ],
      ),
    );
  }

  // BADGES
  Widget _badgesSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium, color: secondary, size: 21),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Lencana Krama Lestari',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
              const Text(
                '3 dari 4 Diraih',
                style: TextStyle(
                  color: primary,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _badge(Icons.spa, 'Pahlawan Canang', 'Setor >10x'),
                _badge(Icons.nightlight_round, 'Purnama Bersih', 'Rutin Aktif'),
                _badge(Icons.recycling, 'Bebas Plastik', '100% Organik'),
                _badge(
                  Icons.military_tech,
                  'Krama Teladan',
                  '64% / 100kg',
                  locked: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(
    IconData icon,
    String title,
    String subtitle, {
    bool locked = false,
  }) {
    return Container(
      width: 96,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: locked ? const Color(0xFFDAE5DC) : surfaceLow,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: locked ? const Color(0xFFDAE5DC) : secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: locked ? muted : secondary, size: 27),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          if (locked)
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: const LinearProgressIndicator(
                value: 0.64,
                minHeight: 5,
                backgroundColor: Color(0xFFC3C9BA),
                color: primary,
              ),
            ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9,
              color: locked ? muted : secondary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // PROGRAM BANNER
  Widget _programBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryContainer,
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Color(0x33FFFFFF),
            child: Icon(Icons.eco, color: Colors.white, size: 29),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Yadnya Nyata untuk Semesta',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Sisa canang & banten diproses jadi pupuk '
                  'kompos subur Banjar Taman.',
                  style: TextStyle(
                    color: Color(0xFFB8D9A7),
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // MENU GROUP
  Widget _menuSection(String title, List<Widget> items) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 9, left: 3),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: muted,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title, {
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap:
          onTap ??
          () => showInfo(
            title,
            'Halaman $title dapat dikembangkan pada bagian ini.',
          ),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Color(0xFFE5F1E7),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: primary, size: 20),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: muted, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _notificationItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Color(0xFFE5F1E7),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_outlined,
              color: primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifikasi',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 3),
                Text(
                  'Aktifkan pemberitahuan aplikasi',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
          Switch(
            value: notificationEnabled,
            activeThumbColor: primary,
            onChanged: (value) {
              setState(() {
                notificationEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }

  // LOGOUT
  Widget _logoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Keluar dari Akun?'),
              content: const Text(
                'Apakah Anda yakin ingin keluar dari akun SIKARA?',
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
                    ).pushNamedAndRemoveUntil('/login', (route) => false);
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
        icon: const Icon(Icons.logout, size: 19),
        label: const Text(
          'Keluar dari Akun',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFDAD6),
          foregroundColor: const Color(0xFF93000A),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: primary.withValues(alpha: 0.045),
          blurRadius: 14,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: WargaColors.secondary, size: 14),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(color: WargaColors.outline, fontSize: 10),
        ),
      ],
    );
  }
}
