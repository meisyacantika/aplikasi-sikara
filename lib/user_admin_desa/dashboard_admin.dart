import 'package:flutter/material.dart';

import 'pembayaran.dart';
import 'pencatatan_limbah.dart';
import 'pickup.dart';

/// Palet warna utama SIKARA sesuai panduan desain.
class SikaraColors {
  static const Color primary = Color(0xFF274D16);
  static const Color secondary = Color(0xFF4C8A2C);
  static const Color tertiary = Color(0xFFEBF5E7);
  static const Color neutral = Color(0xFF1F2923);

  // Turunan halus dari palet utama untuk latar, teks sekunder, dan status.
  static const Color pageBackground = Color(0xFFF3F8F1);
  static const Color cardSurface = Colors.white;
  static const Color softSurface = Color(0xFFF4FAF2);
  static const Color pillHighlight = Color(0xFFD6EECA);
  static const Color badgeBright = Color(0xFF9DE670);
  static const Color mutedText = Color(0xFF5A685E);
  static const Color borderSubtle = Color(0xFFE2EDE0);

  // Status peringatan (penuh / notifikasi).
  static const Color danger = Color(0xFFC62828);
  static const Color dangerSoft = Color(0xFFFDECEC);
}

class DashboardAdminPage extends StatefulWidget {
  const DashboardAdminPage({super.key});

  @override
  State<DashboardAdminPage> createState() => _DashboardAdminPageState();
}

class _DashboardAdminPageState extends State<DashboardAdminPage> {
  int _selectedNavIndex = 0;

  void _showActionInfo(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: SikaraColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  String get _headerTitle {
    switch (_selectedNavIndex) {
      case 0:
        return 'Dasbor';
      case 1:
        return 'Catat';
      case 2:
        return 'Pickup';
      case 3:
        return 'Kas';
      case 4:
        return 'Warga';
      default:
        return 'Dasbor';
    }
  }

  void _openCatatTab() {
    setState(() {
      _selectedNavIndex = 1;
    });
  }

  void _openPickupTab() {
    setState(() {
      _selectedNavIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SikaraColors.pageBackground,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _TopHeaderBar(
              title: _headerTitle,
              onNotificationTap: () =>
                  _showActionInfo('2 notifikasi baru: kapasitas bak 78% & pickup H-3.'),
              onProfileTap: () =>
                  _showActionInfo('Profil: Jero Mangku • Prajuru Banjar Taman'),
            ),
            Expanded(
              child: _selectedNavIndex == 0
                  ? _buildDashboardContent()
                  : _selectedNavIndex == 1
                      ? const PencatatanLimbahPage()
                      : _selectedNavIndex == 2
                          ? PickupPage(
                              onProceedToPayment: () {
                                setState(() {
                                  _selectedNavIndex = 3;
                                });
                              },
                            )
                          : _selectedNavIndex == 3
                              ? const PembayaranPage()
                              : _buildTabPlaceholder(_selectedNavIndex),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNavBar(
        selectedIndex: _selectedNavIndex,
        onTap: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildDashboardContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const _GreetingDepoCard(),
        const SizedBox(height: 14),
        _UrgentBannerCard(
          onOrderPickup: _openPickupTab,
        ),
        const SizedBox(height: 14),
        const _MetricsGrid(),
        const SizedBox(height: 14),
        _OngoingPickupCard(
          onTrackTap: () =>
              _showActionInfo('Melacak posisi Truk Engkel DK 8241 FE...'),
        ),
        const SizedBox(height: 20),
        _QuickActionsSection(
          onActionTap: _showActionInfo,
          onCatatTap: _openCatatTab,
          onPickupTap: _openPickupTab,
        ),
        const SizedBox(height: 20),
        _RecentDepositsCard(
          onSeeAllTap: () =>
              _showActionInfo('Menampilkan seluruh riwayat setoran di balai.'),
        ),
        const SizedBox(height: 16),
        const _PalemahanQuoteCard(),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildTabPlaceholder(int index) {
    const items = [
      ('Dasbor', Icons.dashboard_rounded, 'Ringkasan operasional Banjar Taman.'),
      ('Catat', Icons.hourglass_bottom_rounded, 'Form penimbangan dan pencatatan setoran upakara krama.'),
      ('Pickup', Icons.local_shipping_outlined, 'Kelola jadwal dan pemesanan armada TPS3R.'),
      ('Kas', Icons.account_balance_wallet_outlined, 'Pantau pemasukan dan pengeluaran Kas Banjar.'),
      ('Warga', Icons.groups_outlined, 'Daftar krama aktif penyetor limbah upakara.'),
    ];
    final item = items[index];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: SikaraColors.cardSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SikaraColors.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(item.$2, color: SikaraColors.primary, size: 30),
              ),
              const SizedBox(height: 14),
              Text(
                'Menu ${item.$1}',
                style: const TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.$3,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 13,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => setState(() => _selectedNavIndex = 0),
                style: FilledButton.styleFrom(
                  backgroundColor: SikaraColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Kembali ke Dasbor'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopHeaderBar extends StatelessWidget {
  final String title;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;

  const _TopHeaderBar({
    required this.title,
    required this.onNotificationTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: SikaraColors.cardSurface,
        border: Border(
          bottom: BorderSide(color: SikaraColors.borderSubtle),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: SikaraColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'SIKARA ADMIN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Icon(
                      Icons.temple_hindu_outlined,
                      size: 14,
                      color: SikaraColors.secondary,
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        'Desa Adat Ubud • Banjar Taman',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onNotificationTap,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: SikaraColors.neutral,
                    size: 25,
                  ),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 17,
                      height: 17,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: SikaraColors.danger,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '2',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: SikaraColors.secondary.withValues(alpha: 0.45),
                  width: 1.5,
                ),
              ),
              child: const CircleAvatar(
                radius: 17,
                backgroundColor: SikaraColors.tertiary,
                child: Text(
                  'JM',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GreetingDepoCard extends StatelessWidget {
  const _GreetingDepoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: SikaraColors.tertiary,
                    child: Icon(
                      Icons.person_rounded,
                      color: SikaraColors.primary,
                      size: 28,
                    ),
                  ),
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: SikaraColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRAJURU BANJAR TAMAN',
                      style: TextStyle(
                        color: SikaraColors.secondary,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Om Swastyastu, Jero Mangku',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Senin, 14 April 2025 • Wraspati Umanis',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 7,
                      color: SikaraColors.secondary,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Aktif',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: SikaraColors.borderSubtle),
                  ),
                  child: const Icon(
                    Icons.warehouse_outlined,
                    color: SikaraColors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Depo Upakara Buka (07:00 - 18:00)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Kapasitas Bak Terisi: 78%',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 58,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.78,
                      minHeight: 7,
                      backgroundColor: Color(0xFFD8E6D3),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        SikaraColors.primary,
                      ),
                    ),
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

class _UrgentBannerCard extends StatelessWidget {
  final VoidCallback onOrderPickup;

  const _UrgentBannerCard({required this.onOrderPickup});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            SikaraColors.primary,
            Color(0xFF3A7021),
            SikaraColors.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: SikaraColors.primary.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -18,
            child: Icon(
              Icons.eco_rounded,
              size: 110,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.campaign_outlined,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: SikaraColors.badgeBright,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'Penting',
                                  style: TextStyle(
                                    color: SikaraColors.neutral,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const Text(
                                'H-3 Hari Raya Saraswati',
                                style: TextStyle(
                                  color: SikaraColors.tertiary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text.rich(
                            TextSpan(
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Estimasi timbunan canang, danyuh, & banten melonjak ',
                                ),
                                TextSpan(
                                  text: '3x lipat',
                                  style: TextStyle(fontWeight: FontWeight.w800),
                                ),
                                TextSpan(
                                  text: ' di seluruh pekarangan krama.',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: onOrderPickup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: SikaraColors.neutral,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Pesan Armada Pickup Tambahan',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
                    ),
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

class _MetricsGrid extends StatelessWidget {
  const _MetricsGrid();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                icon: Icons.compost_rounded,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: '↗ +14%',
                badgeBg: SikaraColors.tertiary,
                badgeColor: SikaraColors.secondary,
                mainValue: '3.420',
                unitText: ' kg',
                subtitle: 'Upakara Bulan Ini',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                icon: Icons.groups_rounded,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: '87% KK',
                badgeBg: Colors.transparent,
                badgeColor: SikaraColors.secondary,
                mainValue: '184',
                unitText: ' / 210 KK',
                subtitle: 'Krama Aktif Menyetor',
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                icon: Icons.restore_from_trash_outlined,
                iconBg: SikaraColors.dangerSoft,
                iconColor: SikaraColors.danger,
                badgeText: 'Penuh',
                badgeBg: SikaraColors.dangerSoft,
                badgeColor: SikaraColors.danger,
                mainValue: '780',
                unitText: ' / 1k kg',
                subtitle: 'Perlu Jemput Segera',
                subtitleColor: SikaraColors.danger,
                subtitleBold: true,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                icon: Icons.payments_outlined,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: 'Kas Banjar',
                badgeBg: Colors.transparent,
                badgeColor: SikaraColors.secondary,
                mainValue: 'Rp 1,45M',
                mainValueColor: SikaraColors.secondary,
                unitText: '',
                subtitle: 'Operasional Mandiri',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String badgeText;
  final Color badgeBg;
  final Color badgeColor;
  final String mainValue;
  final Color mainValueColor;
  final String unitText;
  final String subtitle;
  final Color subtitleColor;
  final bool subtitleBold;

  const _MetricCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.badgeText,
    required this.badgeBg,
    required this.badgeColor,
    required this.mainValue,
    this.mainValueColor = SikaraColors.neutral,
    required this.unitText,
    required this.subtitle,
    this.subtitleColor = SikaraColors.mutedText,
    this.subtitleBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 19),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: badgeBg == Colors.transparent ? 0 : 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  mainValue,
                  style: TextStyle(
                    color: mainValueColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                if (unitText.isNotEmpty)
                  Text(
                    unitText,
                    style: const TextStyle(
                      color: SikaraColors.mutedText,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: subtitleColor,
              fontSize: 11.5,
              fontWeight: subtitleBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _OngoingPickupCard extends StatelessWidget {
  final VoidCallback onTrackTap;

  const _OngoingPickupCard({required this.onTrackTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.circle,
                size: 8,
                color: SikaraColors.secondary,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'PENJEMPUTAN BERLANGSUNG',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Truk Reguler',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFD9EED1), Color(0xFFBEDFB2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.local_shipping_rounded,
                    color: SikaraColors.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TPS3R Lestari Mandiri',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Truk Engkel • DK 8241 FE (Pak Wayan)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 13,
                            color: SikaraColors.neutral,
                          ),
                          SizedBox(width: 4),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '14:15 WITA ',
                                    style: TextStyle(
                                      color: SikaraColors.neutral,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '(~18 menit lagi)',
                                    style: TextStyle(
                                      color: SikaraColors.mutedText,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              overflow: TextOverflow.ellipsis,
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
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: 108,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(painter: _MapPreviewPainter()),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          SikaraColors.neutral.withValues(alpha: 0.72),
                        ],
                        stops: const [0.38, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 10,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.navigation_rounded,
                          color: SikaraColors.badgeBright,
                          size: 15,
                        ),
                        const SizedBox(width: 6),
                        const Expanded(
                          child: Text(
                            'Driver melintas Jl. Raya Suweta',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '1.8 km',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: FilledButton.icon(
              onPressed: onTrackTap,
              style: FilledButton.styleFrom(
                backgroundColor: SikaraColors.tertiary,
                foregroundColor: SikaraColors.neutral,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.map_outlined, size: 18),
              label: const Text(
                'Lacak Posisi Truk & Konfirmasi Bak',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFE7EFE5);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final minorRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.28),
      Offset(size.width * 0.65, size.height * 0.85),
      minorRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, 0),
      Offset(size.width * 0.42, size.height),
      minorRoad,
    );

    final routePath = Path()
      ..moveTo(size.width * 0.08, size.height * 0.65)
      ..quadraticBezierTo(
        size.width * 0.38,
        size.height * 0.12,
        size.width * 0.78,
        size.height * 0.48,
      );
    canvas.drawPath(routePath, roadPaint);

    final activeRoute = Paint()
      ..color = SikaraColors.secondary
      ..strokeWidth = 3.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(routePath, activeRoute);

    // Titik awal (truk) & tujuan (depo).
    final haloPaint = Paint()
      ..color = SikaraColors.secondary.withValues(alpha: 0.22);
    final truckDot = Offset(size.width * 0.28, size.height * 0.44);
    canvas.drawCircle(truckDot, 13, haloPaint);
    canvas.drawCircle(truckDot, 6, Paint()..color = SikaraColors.secondary);
    canvas.drawCircle(truckDot, 2.5, Paint()..color = Colors.white);

    final depoDot = Offset(size.width * 0.78, size.height * 0.48);
    canvas.drawCircle(depoDot, 10, Paint()..color = SikaraColors.primary.withValues(alpha: 0.2));
    canvas.drawCircle(depoDot, 5.5, Paint()..color = SikaraColors.primary);
    canvas.drawCircle(depoDot, 2.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _QuickActionsSection extends StatelessWidget {
  final ValueChanged<String> onActionTap;
  final VoidCallback onCatatTap;
  final VoidCallback onPickupTap;

  const _QuickActionsSection({
    required this.onActionTap,
    required this.onCatatTap,
    required this.onPickupTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Aksi Cepat Prajuru',
              style: TextStyle(
                color: SikaraColors.neutral,
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'Layanan Harian',
              style: TextStyle(
                color: SikaraColors.mutedText,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.hourglass_bottom_rounded,
                title: 'Timbang Upakara',
                subtitle: 'Catat setoran krama',
                isFeatured: true,
                onTap: onCatatTap,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.local_shipping_outlined,
                title: 'Pesan Pickup',
                subtitle: 'Armada TPS3R Ubud',
                onTap: onPickupTap,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.stars_outlined,
                title: 'Verifikasi Poin',
                subtitle: 'Kupon sembako krama',
                onTap: () => onActionTap('Membuka daftar Verifikasi Poin...'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.assignment_outlined,
                title: 'Laporan Desa',
                subtitle: 'Ekspor data bulanan',
                onTap: () => onActionTap('Menyiapkan ekspor Laporan Desa...'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isFeatured;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isFeatured = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isFeatured ? SikaraColors.primary : SikaraColors.cardSurface;
    final titleColor = isFeatured ? Colors.white : SikaraColors.neutral;
    final subtitleColor =
        isFeatured ? SikaraColors.tertiary : SikaraColors.mutedText;
    final iconBg = isFeatured
        ? Colors.white.withValues(alpha: 0.16)
        : SikaraColors.tertiary;
    final iconColor = isFeatured ? Colors.white : SikaraColors.primary;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: isFeatured
                ? null
                : Border.all(color: SikaraColors.borderSubtle),
            boxShadow: [
              BoxShadow(
                color: SikaraColors.primary.withValues(alpha: isFeatured ? 0.18 : 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: subtitleColor,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentDepositsCard extends StatelessWidget {
  final VoidCallback onSeeAllTap;

  const _RecentDepositsCard({required this.onSeeAllTap});

  static const _deposits = [
    _DepositItem(
      initials: 'NM',
      name: 'Ni Luh Putu Meisya',
      timeAgo: 'Baru saja',
      isRecent: true,
      description: 'Canang sari & bunga tabur segar',
      weight: '4.5 kg',
      points: '+90 Poin',
      avatarBg: Color(0xFFD9EED1),
    ),
    _DepositItem(
      initials: 'GO',
      name: 'I Gusti Ngurah Oka',
      timeAgo: '25 mnt lalu',
      isRecent: false,
      description: 'Janur, kelapa, & ron batangan',
      weight: '8.2 kg',
      points: '+123 Poin',
      avatarBg: Color(0xFFCDE7C3),
    ),
    _DepositItem(
      initials: 'KW',
      name: 'I Ketut Wartawan',
      timeAgo: '1 jam lalu',
      isRecent: false,
      description: 'Sisa banten pejati pasca piodalan',
      weight: '12.0 kg',
      points: '+240 Poin',
      avatarBg: Color(0xFFE3F2DC),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.history_rounded,
                color: SikaraColors.neutral,
                size: 20,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Setoran Terkini di Balai',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: onSeeAllTap,
                style: TextButton.styleFrom(
                  foregroundColor: SikaraColors.secondary,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < _deposits.length; i++) ...[
            _DepositTile(item: _deposits[i]),
            if (i != _deposits.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _DepositItem {
  final String initials;
  final String name;
  final String timeAgo;
  final bool isRecent;
  final String description;
  final String weight;
  final String points;
  final Color avatarBg;

  const _DepositItem({
    required this.initials,
    required this.name,
    required this.timeAgo,
    required this.isRecent,
    required this.description,
    required this.weight,
    required this.points,
    required this.avatarBg,
  });
}

class _DepositTile extends StatelessWidget {
  final _DepositItem item;

  const _DepositTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: SikaraColors.softSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: item.avatarBg,
            child: Text(
              item.initials,
              style: const TextStyle(
                color: SikaraColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.timeAgo,
                      style: TextStyle(
                        color: item.isRecent
                            ? SikaraColors.secondary
                            : SikaraColors.mutedText,
                        fontSize: 10.5,
                        fontWeight: item.isRecent
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SikaraColors.mutedText,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 7,
                  runSpacing: 5,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: SikaraColors.borderSubtle),
                      ),
                      child: Text(
                        item.weight,
                        style: const TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: SikaraColors.pillHighlight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.autorenew_rounded,
                            size: 11,
                            color: SikaraColors.primary,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            item.points,
                            style: const TextStyle(
                              color: SikaraColors.primary,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PalemahanQuoteCard extends StatelessWidget {
  const _PalemahanQuoteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SikaraColors.tertiary,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD9EBD2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: SikaraColors.pillHighlight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.self_improvement_rounded,
              color: SikaraColors.primary,
              size: 23,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PALEMAHAN BANJAR TAMAN',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '“Ngewentenang desa asri, nglaksanayang Tri Hita Karana saking luu upakara dados amreta.”',
                  style: TextStyle(
                    color: Color(0xFF364939),
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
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
}

class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.selectedIndex,
    required this.onTap,
  });

  static const _items = [
    (Icons.dashboard_rounded, Icons.dashboard_outlined, 'Dasbor'),
    (Icons.hourglass_bottom_rounded, Icons.hourglass_bottom_outlined, 'Catat'),
    (Icons.local_shipping_rounded, Icons.local_shipping_outlined, 'Pickup'),
    (Icons.account_balance_wallet_rounded, Icons.account_balance_wallet_outlined, 'Kas'),
    (Icons.groups_rounded, Icons.groups_outlined, 'Warga'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: SikaraColors.cardSurface,
        border: Border(
          top: BorderSide(color: SikaraColors.borderSubtle),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: List.generate(_items.length, (index) {
              final isSelected = index == selectedIndex;
              final item = _items[index];
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? SikaraColors.pillHighlight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected ? item.$1 : item.$2,
                          size: 22,
                          color: isSelected
                              ? SikaraColors.primary
                              : SikaraColors.mutedText,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.$3,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: isSelected
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: isSelected
                                ? SikaraColors.primary
                                : SikaraColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: SikaraColors.cardSurface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: SikaraColors.borderSubtle),
    boxShadow: [
      BoxShadow(
        color: SikaraColors.primary.withValues(alpha: 0.05),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
