import 'package:flutter/material.dart';

import '../core/utils/formatters.dart';
import 'peta_upakara_page.dart';
import 'poin_lestari_page.dart';
import 'profil_krama_page.dart';
import 'setor_upakara_page.dart';
import 'state/warga_state.dart';
import 'widgets/warga_bottom_nav.dart';

class BerandaKramaPage extends StatefulWidget {
  final int initialTab;

  const BerandaKramaPage({super.key, this.initialTab = 0});

  @override
  State<BerandaKramaPage> createState() => _BerandaKramaPageState();
}

class _BerandaKramaPageState extends State<BerandaKramaPage> {
  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color background = Color(0xFFF1FCF3);
  static const Color surface = Colors.white;
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color textColor = Color(0xFF141E18);
  static const Color textSecondary = Color(0xFF43493D);
  static const Color outline = Color(0xFF73796C);

  static const String fontFamily = 'PlusJakartaSans';

  late int _selectedTab;
  late final WargaSessionState _wargaState;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab.clamp(0, 4);
    _wargaState = WargaSessionState();
  }

  @override
  void dispose() {
    _wargaState.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    if (_selectedTab == index) return;
    setState(() {
      _selectedTab = index;
    });
  }

  void _showNotifications() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Notifikasi Krama'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('• +84 Poin setoran Canang & Dupa Dingin telah diverifikasi.'),
            SizedBox(height: 8),
            Text('• H-3 Galungan: Drop Point Banjar Taman buka 06:00 – 18:00.'),
            SizedBox(height: 8),
            Text('• Voucher Pupuk Kompos 5kg tersedia di Koperasi Banjar.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showSopDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('SOP Penyetoran Upakara'),
        content: const Text(
          '1. Pisahkan limbah organik dari kantong plastik dan mika.\n'
          '2. Pastikan bara dupa sudah padam sempurna.\n'
          '3. Lepaskan hekter/stapler dan kawat besi.\n'
          '4. Serahkan ke petugas banjar untuk penimbangan & poin.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _wargaState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: background,
          body: IndexedStack(
            index: _selectedTab,
            children: [
              _buildBerandaContent(context),
              PetaUpakaraPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                wargaState: _wargaState,
              ),
              SetorUpakaraPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                wargaState: _wargaState,
              ),
              PoinLestariPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                wargaState: _wargaState,
              ),
              ProfilKramaPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                wargaState: _wargaState,
              ),
            ],
          ),
          bottomNavigationBar: WargaBottomNavBar(
            selectedIndex: _selectedTab,
            onTap: _selectTab,
          ),
        );
      },
    );
  }

  Widget _buildBerandaContent(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildGreeting(),
                const SizedBox(height: 20),

                _buildEcoPointCard(),
                const SizedBox(height: 20),

                _buildGalunganBanner(),
                const SizedBox(height: 24),

                _buildDropPointSection(),
                const SizedBox(height: 24),

                _buildActivitySection(),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: BoxDecoration(
        color: background.withValues(alpha: 0.95),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _selectTab(4),
            child: Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primaryContainer.withValues(alpha: 0.1),
              ),
              child: ClipOval(
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida/AEtjO1UWqOGEr4seJnk7GbFjKojCi69CKVR9IjIc2ngCYaNRT9QJA-FKiXsWWybsTm3HsxeWL73vXx6rlVALCJx73l-pIsJp9yY_6-3UfWTUASp0FZZv-Imt0bWE1V3t2GPjj0iZn01GZbdUkE496ts-aCdVcoJZ-VnSy0u7RDbPJX-PeW1FWnmuHQRhnJX3JOzmxb1IZtEKtz20oOqWcFJ8WZ9ZcUMTB6FoCTlYmAcmPNyd8ceXUUgOn_GvdX_AGKd9R6LCOstChf8JKA',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const Icon(Icons.person, color: primary),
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
                        fontFamily: fontFamily,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: primary,
                      ),
                    ),
                    const SizedBox(width: 7),
                    _pill(
                      'Krama',
                      backgroundColor: secondaryContainer,
                      textColor: const Color(0xFF072100),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: secondary),
                    const SizedBox(width: 3),
                    const Expanded(
                      child: Text(
                        'Desa Adat Ubud • Banjar Taman',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: textSecondary,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_drop_down,
                      size: 17,
                      color: textSecondary,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Stack(
            children: [
              IconButton(
                onPressed: _showNotifications,
                icon: const Icon(
                  Icons.notifications_outlined,
                  size: 25,
                  color: textSecondary,
                ),
              ),
              Positioned(
                top: 7,
                right: 7,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: Color(0xFFBA1A1A),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '3',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // GREETING
  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _pill(
              '🌿  Warga Aktif Lestari',
              backgroundColor: secondaryContainer,
              textColor: const Color(0xFF072100),
            ),
            _pill(
              '✓ Terverifikasi Banjar',
              backgroundColor: surfaceContainer,
              textColor: textSecondary,
            ),
          ],
        ),

        const SizedBox(height: 16),

        const Text(
          'Om Swastyastu, Halo Meisya 👋',
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 23,
            height: 1.3,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          'Krama Banjar Taman, Desa Adat Ubud',
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 13,
            color: textSecondary,
          ),
        ),
      ],
    );
  }

  // ECO POINT CARD
  Widget _buildEcoPointCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primary, primaryContainer, Color(0xFF1B3D10)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.25),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.stars, color: Color(0xFF91BE7A), size: 16),
                        SizedBox(width: 5),
                        Text(
                          'TABUNGAN ECO-POIN',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF91BE7A),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          formatNumber(_wargaState.currentPoints),
                          style: const TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 7),
                        const Text(
                          'Poin',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: secondaryContainer,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 3),

                    Text(
                      '≈ ${formatRupiah(_wargaState.currentPoints * 20)} / Voucher Pupuk Organik',
                      style: const TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 11,
                        color: Color(0xFFDCEBDD),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              ElevatedButton.icon(
                onPressed: () => _selectTab(3),
                icon: const Icon(
                  Icons.redeem,
                  size: 17,
                  color: Color(0xFF072100),
                ),
                label: const Text(
                  'Tukar Poin',
                  style: TextStyle(
                    fontFamily: fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF072100),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: secondaryContainer,
                  elevation: 2,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  shape: const StadiumBorder(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _MetricItem(
                    label: 'Total Setoran',
                    value: '${_wargaState.depositCount} Kali',
                  ),
                ),
                Expanded(
                  child: _MetricItem(
                    label: 'Berat Limbah',
                    value: '${_wargaState.totalWeightKg} kg',
                    bordered: true,
                  ),
                ),
                Expanded(
                  child: _MetricItem(
                    label: 'Reduksi CO₂',
                    value: '${_wargaState.co2ReducedKg} kg',
                    highlighted: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // GALUNGAN BANNER
  Widget _buildGalunganBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD97706).withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.event_available,
              color: Color(0xFFD97706),
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Menjelang Hari Raya Galungan 🌿',
                  style: TextStyle(
                    fontFamily: fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF92400E),
                  ),
                ),

                const SizedBox(height: 6),

                const Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 12,
                      height: 1.5,
                      color: Color(0xFF78350F),
                    ),
                    children: [
                      TextSpan(
                        text:
                            'Volume canang & janur meningkat. '
                            'Drop Point Balai Banjar Taman buka ',
                      ),
                      TextSpan(
                        text: '06:00 – 18:00 WITA.',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF92400E),
                        ),
                      ),
                      TextSpan(
                        text:
                            ' Mohon siapkan wadah terpilah '
                            'tanpa kantong kresek plastik.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.warning, size: 14, color: Color(0xFFB45309)),
                    const SizedBox(width: 4),
                    const Text(
                      'H-3 Galungan',
                      style: TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFB45309),
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: _showSopDialog,
                      child: const Text(
                        'Baca SOP Penyetoran',
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                          color: Color(0xFF92400E),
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
    );
  }

  // DROP POINT SECTION
  Widget _buildDropPointSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Titik Kumpul Terdekat',
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            TextButton(
              onPressed: () => _selectTab(1),
              child: const Text(
                'Peta Lengkap →',
                style: TextStyle(
                  fontFamily: fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: secondary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.temple_hindu,
                      color: primary,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Drop Point Balai Banjar Taman',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.circle, size: 8, color: secondary),
                            SizedBox(width: 5),
                            Text(
                              'Buka',
                              style: TextStyle(
                                fontFamily: fontFamily,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: secondary,
                              ),
                            ),
                            Text(
                              ' • Beroperasi hingga 18:00 WITA',
                              style: TextStyle(
                                fontFamily: fontFamily,
                                fontSize: 10,
                                color: textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  _pill(
                    '350 m',
                    backgroundColor: const Color(0xFFDAF5C9),
                    textColor: primary,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // CAPACITY
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: surfaceLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.inventory_2, color: secondary, size: 16),
                            SizedBox(width: 5),
                            Text(
                              'Kapasitas Penampungan',
                              style: TextStyle(
                                fontFamily: fontFamily,
                                fontSize: 11,
                                color: textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '65% Terisi',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: const LinearProgressIndicator(
                        value: 0.65,
                        minHeight: 9,
                        backgroundColor: Color(0xFFDAE5DC),
                        valueColor: AlwaysStoppedAnimation<Color>(secondary),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Tersedia ruang untuk ± 45 kg sampah canang hari ini.',
                      style: TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 10,
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'LIMBAH YANG DITERIMA:',
                style: TextStyle(
                  fontFamily: fontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: textSecondary,
                ),
              ),

              const SizedBox(height: 8),

              Wrap(
                spacing: 6,
                runSpacing: 7,
                children: [
                  _wasteChip('Canang & Banten'),
                  _wasteChip('Dupa Dingin'),
                  _wasteChip('Bunga Segar'),
                  _wasteChip('Kulit Kelapa / Danyuh'),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: () => _selectTab(1),
                  icon: const Icon(Icons.near_me, color: secondary, size: 18),
                  label: const Text(
                    'Petunjuk Arah (Navigasi Peta)',
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE0EBE2),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ACTIVITY SECTION
  Widget _buildActivitySection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Aktivitas Terkini',
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            TextButton(
              onPressed: () => _selectTab(3),
              child: const Text(
                'Lihat Semua Riwayat →',
                style: TextStyle(
                  fontFamily: fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: secondary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: _cardDecoration(),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: surfaceLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.spa, size: 25, color: secondary),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _wargaState.transactions.first['name'] as String,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _wargaState.transactions.first['location'] as String,
                      style: const TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 11,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _wargaState.transactions.first['date'] as String,
                      style: const TextStyle(
                        fontFamily: fontFamily,
                        fontSize: 10,
                        color: outline,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 6),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _pill(
                    '${(_wargaState.transactions.first['points'] as int) > 0 ? '+ ' : ''}${_wargaState.transactions.first['points']} Poin',
                    backgroundColor: secondaryContainer,
                    textColor: const Color(0xFF072100),
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    children: [
                      Icon(Icons.done_all, color: secondary, size: 12),
                      SizedBox(width: 3),
                      Text(
                        'Terverifikasi',
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: secondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // HELPERS
  Widget _pill(
    String text, {
    required Color backgroundColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: fontFamily,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  Widget _wasteChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: surfaceContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 13, color: secondary),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: fontFamily,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: primary.withValues(alpha: 0.07)),
      boxShadow: [
        BoxShadow(
          color: primary.withValues(alpha: 0.06),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

// METRIC WIDGET
class _MetricItem extends StatelessWidget {
  final String label;
  final String value;
  final bool bordered;
  final bool highlighted;

  const _MetricItem({
    required this.label,
    required this.value,
    this.bordered = false,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        border: bordered
            ? const Border.symmetric(
                vertical: BorderSide(color: Color(0x20FFFFFF)),
              )
            : null,
      ),
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 10,
              color: Color(0xFFDAE5DC),
            ),
          ),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: highlighted ? const Color(0xFFAFF589) : Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
