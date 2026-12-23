import 'package:flutter/material.dart';

import '../core/utils/formatters.dart';
import '../core/widgets/sikara_ui.dart';
import 'jadwal.dart';
import 'permintaan.dart';
import 'profil_mitra_page.dart';
import 'saldo_page.dart';
import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';
import 'widgets/mitra_header.dart';

class BerandaMitraPage extends StatefulWidget {
  final int initialTab;

  const BerandaMitraPage({super.key, this.initialTab = 0});

  @override
  State<BerandaMitraPage> createState() => _BerandaMitraPageState();
}

class _BerandaMitraPageState extends State<BerandaMitraPage> {
  static const Color primary = MitraColors.primary;
  static const Color primaryContainer = MitraColors.primaryContainer;
  static const Color secondary = MitraColors.secondary;
  static const Color secondaryContainer = MitraColors.secondaryContainer;
  static const Color surface = MitraColors.surface;
  static const Color surfaceLow = MitraColors.surfaceLow;
  static const Color surfaceContainer = MitraColors.surfaceContainer;
  static const Color surfaceHigh = MitraColors.surfaceHigh;
  static const Color onSurface = MitraColors.onSurface;
  static const Color muted = MitraColors.muted;

  late int _selectedTab;
  late final MitraSessionState _mitraState;

  bool get isOpActive => _mitraState.isOpActive;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab.clamp(0, 4);
    _mitraState = MitraSessionState();
  }

  @override
  void dispose() {
    _mitraState.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    if (_selectedTab == index) return;
    setState(() {
      _selectedTab = index;
    });
  }

  void toggleStatus() {
    _mitraState.toggleOpStatus();
  }

  Widget card({
    required Widget child,
    Color color = Colors.white,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.07),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget sectionTitle(String title, {String? trailing}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: onSurface,
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: secondary,
            ),
          ),
      ],
    );
  }

  Widget statusBadge(
    String text, {
    Color background = secondaryContainer,
    Color foreground = primary,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget buildHeader() {
    return MitraHeaderBar(
      leadingIcon: Icons.eco,
      isOperationalActive: isOpActive,
      showNotificationDot: _mitraState.showNewRequest,
      onNotificationTap: () => showSikaraSnackBar(
        context,
        _mitraState.showNewRequest
            ? '1 permintaan penjemputan baru dari Banjar Taman.'
            : 'Tidak ada permintaan baru yang menunggu.',
      ),
      onProfileTap: () => _selectTab(4),
    );
  }

  // STATUS OPERASIONAL
  Widget buildOperationalStatus() {
    return card(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.circle, color: secondary, size: 12),
                  SizedBox(width: 9),
                  Text(
                    'Status Operasional',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: onSurface,
                    ),
                  ),
                ],
              ),
              Switch(
                value: isOpActive,
                onChanged: (value) {
                  toggleStatus();
                },
                activeThumbColor: Colors.white,
                activeTrackColor: primaryContainer,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.grey.shade400,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isOpActive
                        ? 'Aktif Menerima Order'
                        : 'Istirahat / Non-aktif',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isOpActive ? primary : muted,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Row(
                    children: [
                      Icon(Icons.local_shipping, size: 16, color: muted),
                      SizedBox(width: 5),
                      Text(
                        'Truk Isuzu Elf (DK 8241 FE)',
                        style: TextStyle(fontSize: 12, color: muted),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: surfaceContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.sensors, color: primaryContainer),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // PERMINTAAN BARU
  Widget buildNewRequest() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryContainer,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              statusBadge('1 Permintaan Baru', icon: Icons.priority_high),
              const Text(
                'Baru saja',
                style: TextStyle(fontSize: 11, color: Color(0xFF91BE7A)),
              ),
            ],
          ),
          const SizedBox(height: 17),
          const Text(
            'Banjar Taman, Ubud',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            '850 kg limbah canang & upakara',
            style: TextStyle(fontSize: 13, color: Color(0xFF91BE7A)),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tarif Pengangkutan',
                  style: TextStyle(color: Color(0xFF91BE7A), fontSize: 12),
                ),
                Text(
                  'Rp 200.000',
                  style: TextStyle(
                    color: secondaryContainer,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => _selectTab(1),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Tinjau Permintaan',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SALDO
  Widget buildBalance() {
    return card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 35,
                height: 35,
                decoration: const BoxDecoration(
                  color: surfaceContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.account_balance_wallet,
                  color: primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Hak Pembayaran',
                  style: TextStyle(
                    color: muted,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              statusBadge(
                'Siap Tarik',
                background: surfaceLow,
                foreground: secondary,
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(
            formatRupiah(_mitraState.currentBalance),
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: onSurface,
            ),
          ),
          const SizedBox(height: 17),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: () => _selectTab(3),
                icon: const Icon(Icons.payments, size: 18),
                label: const Text('Tarik Saldo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: surfaceContainer,
                  foregroundColor: primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _selectTab(3),
                child: const Row(
                  children: [
                    Text(
                      'Lihat Rincian',
                      style: TextStyle(
                        color: muted,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    Icon(Icons.chevron_right, color: muted, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // RINGKASAN KINERJA
  Widget buildStatistics() {
    return Row(
      children: [
        Expanded(
          child: buildStatCard(
            icon: Icons.sync_alt,
            value: '3',
            unit: 'Rit',
            description: 'Tugas Selesai Hari Ini',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: buildStatCard(
            icon: Icons.scale,
            value: '2.4',
            unit: 'Ton',
            description: 'Total Muatan Dikelola',
          ),
        ),
      ],
    );
  }

  Widget buildStatCard({
    required IconData icon,
    required String value,
    required String unit,
    required String description,
  }) {
    return Container(
      height: 145,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: const BoxDecoration(
              color: Color(0xFFDAE5DC),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: secondary, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value,
                      style: const TextStyle(
                        color: onSurface,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: ' $unit',
                      style: const TextStyle(color: muted, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(color: muted, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // JADWAL ANGKUT
  Widget buildSchedule() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Jadwal Angkut Hari Ini', trailing: '2 Jadwal'),
        const SizedBox(height: 13),
        buildScheduleItem(
          time: '10:30',
          title: 'Banjar Tebesaya',
          status: 'Siap Jalan',
          description: 'Limbah Janur & Bunga • ±1.200 kg',
          distance: '3.2 km dari pos',
          icon: Icons.compost,
          statusIcon: Icons.check_circle,
          confirmed: true,
        ),
        const SizedBox(height: 11),
        buildScheduleItem(
          time: '14:00',
          title: 'Balai Banjar Taman',
          status: 'Menunggu',
          description: 'Limbah Upakara Kuningan • ±900 kg',
          distance: 'Kordinasi dengan Kelihan Banjar',
          icon: Icons.yard,
          statusIcon: Icons.schedule,
          confirmed: false,
        ),
      ],
    );
  }

  Widget buildScheduleItem({
    required String time,
    required String title,
    required String status,
    required String description,
    required String distance,
    required IconData icon,
    required IconData statusIcon,
    required bool confirmed,
  }) {
    return card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: confirmed ? surfaceContainer : surfaceHigh,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                const Text('WITA', style: TextStyle(fontSize: 9, color: muted)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    statusBadge(
                      status,
                      icon: statusIcon,
                      background: confirmed ? secondaryContainer : surfaceHigh,
                      foreground: confirmed ? primary : muted,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(icon, color: muted, size: 16),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        description,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, color: muted),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: surfaceLow.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              confirmed
                                  ? Icons.near_me_outlined
                                  : Icons.info_outline,
                              color: secondary,
                              size: 15,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                distance,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          if (confirmed) {
                            Navigator.of(context).pushNamed('/detail-penjemputan');
                            return;
                          }
                          showSikaraSnackBar(
                            context,
                            'Menghubungi Kelihan $title...',
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          children: [
                            Text(
                              confirmed ? 'Buka Peta' : 'Kontak',
                              style: TextStyle(
                                color: confirmed ? primary : secondary,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(width: 3),
                            Icon(
                              confirmed ? Icons.near_me : Icons.call,
                              color: secondary,
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BANNER PENUTUP
  Widget buildEncouragement() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: Colors.white,
            child: Icon(Icons.spa, color: secondary),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Matur Suksma, Bli!',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: onSurface,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Menjaga kesucian palemahan Bali dari sampah upakara.',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBerandaContent() {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildOperationalStatus(),
                  if (_mitraState.showNewRequest) ...[
                    const SizedBox(height: 18),
                    buildNewRequest(),
                  ],
                  const SizedBox(height: 18),
                  buildBalance(),
                  const SizedBox(height: 18),
                  buildStatistics(),
                  const SizedBox(height: 22),
                  buildSchedule(),
                  const SizedBox(height: 18),
                  buildEncouragement(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _mitraState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: surface,
          body: IndexedStack(
            index: _selectedTab,
            children: [
              _buildBerandaContent(),
              PermintaanPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                mitraState: _mitraState,
              ),
              JadwalPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                mitraState: _mitraState,
              ),
              SaldoPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                mitraState: _mitraState,
              ),
              ProfilMitraPage(
                showBottomNav: false,
                onNavigateToTab: _selectTab,
                mitraState: _mitraState,
              ),
            ],
          ),
          bottomNavigationBar: MitraBottomNavBar(
            selectedIndex: _selectedTab,
            onTap: _selectTab,
            requestBadge: _mitraState.navRequestBadge,
          ),
        );
      },
    );
  }
}
