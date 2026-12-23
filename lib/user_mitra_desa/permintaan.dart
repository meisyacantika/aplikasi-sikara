import 'dart:async';
import 'package:flutter/material.dart';

import 'beranda_mitra_page.dart';
import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';
import 'widgets/mitra_header.dart';

class PermintaanPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final MitraSessionState? mitraState;

  const PermintaanPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.mitraState,
  });

  @override
  State<PermintaanPage> createState() => _PermintaanPageState();
}

class _PermintaanPageState extends State<PermintaanPage> {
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
  static const Color errorColor = MitraColors.errorColor;

  int selectedFilter = 0;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 1) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaMitraPage(initialTab: index)),
    );
  }

  bool _localShowNewRequest = true;
  bool _localRequestAccepted = false;

  bool get showNewRequest =>
      widget.mitraState?.showNewRequest ?? _localShowNewRequest;
  bool get requestAccepted =>
      widget.mitraState?.requestAccepted ?? _localRequestAccepted;

  int remainingSeconds = 14 * 60 + 52;
  Timer? countdownTimer;

  @override
  void initState() {
    super.initState();

    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        if (mounted) {
          setState(() {
            remainingSeconds--;
          });
        }
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  String get countdownText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Widget card({
    required Widget child,
    Color color = Colors.white,
    EdgeInsets padding = const EdgeInsets.all(16),
    double radius = 16,
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget appText(
    String text, {
    double size = 13,
    Color color = onSurface,
    FontWeight weight = FontWeight.normal,
    int? maxLines,
  }) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: TextStyle(fontSize: size, color: color, fontWeight: weight),
    );
  }

  Widget badge(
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
          appText(text, size: 10, color: foreground, weight: FontWeight.w700),
        ],
      ),
    );
  }

  // HEADER
  Widget buildHeader() {
    return MitraHeaderBar(
      leadingIcon: Icons.eco,
      isOperationalActive: widget.mitraState?.isOpActive ?? true,
      showNotificationDot: showNewRequest,
      onNotificationTap: () => showMessage(
        showNewRequest
            ? '1 permintaan baru menunggu konfirmasi Anda.'
            : 'Semua permintaan telah direspon.',
      ),
      onProfileTap: () => _handleTabTap(4),
    );
  }

  // FILTER TABS
  Widget buildFilters() {
    final filters = ['Semua (3)', 'Menunggu Respon', 'Diterima (2)'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(filters.length, (index) {
          final active = selectedFilter == index;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  selectedFilter = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: active ? primary : surfaceContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    appText(
                      filters[index],
                      size: 12,
                      color: active ? Colors.white : muted,
                      weight: FontWeight.w700,
                    ),
                    if (index == 1) ...[
                      const SizedBox(width: 7),
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: errorColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: appText(
                            showNewRequest ? '1' : '0',
                            size: 10,
                            color: Colors.white,
                            weight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // PERMINTAAN BARU
  Widget buildNewRequest() {
    return card(
      radius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              badge(
                'Permintaan Baru',
                background: const Color(0xFFFFF0D5),
                foreground: const Color(0xFF8A4B00),
                icon: Icons.circle,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE8E6),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.timer, size: 17, color: errorColor),
                    const SizedBox(width: 5),
                    appText(
                      countdownText,
                      size: 12,
                      color: errorColor,
                      weight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          appText(
            'Banjar Taman, Desa Adat Ubud',
            size: 17,
            weight: FontWeight.bold,
          ),
          const SizedBox(height: 5),
          const Row(
            children: [
              Icon(Icons.location_on, color: secondary, size: 16),
              SizedBox(width: 4),
              Text(
                'Kecamatan Ubud, Gianyar',
                style: TextStyle(fontSize: 12, color: muted),
              ),
            ],
          ),

          const SizedBox(height: 13),

          // GAMBAR LOKASI
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAKOB6ZhHY0xhqBZxuz9ASSpt1cmcGjPfYRg48JmfePZCQRxoQDIjSYn-b-c1zcycObJUhmvDG9iGULFq7VLSFT28JQm6O1BniGKUhqLJeXgn9PiG8aA67pqQwruS7XAkVatv182wBcrUBT1UuX-mRd6BWfaZutUiBGWDo5tY1xxJl0MncplESDL_twADIYug00V1RIwlutrx7rVBoOZIl-YU3bZsp7ZANkHvAYnQ8',
                  width: double.infinity,
                  height: 145,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 145,
                      color: surfaceContainer,
                      child: const Center(
                        child: Icon(Icons.image, color: secondary, size: 40),
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 9,
                  left: 9,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xDD29332C),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.compost,
                          color: secondaryContainer,
                          size: 15,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Ritual Waste (Canang & Bunga)',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // SPESIFIKASI
          Row(
            children: [
              Expanded(
                child: buildSpecification(
                  icon: Icons.scale,
                  label: 'Estimasi Muatan',
                  value: '850 kg',
                  description: 'Limbah Canang & Dupa',
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: buildSpecification(
                  icon: Icons.payments,
                  label: 'Ongkos Ritase',
                  value: 'Rp 200.000',
                  description: 'Tarif Desa Adat',
                  isPrice: true,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // JADWAL
          buildInformation(
            icon: Icons.schedule,
            title: 'Jadwal Angkut',
            description: 'Hari ini, 14:00 - 16:00 WITA',
            background: surfaceLow,
          ),

          const SizedBox(height: 8),

          // CATATAN LOKASI
          buildInformation(
            icon: Icons.info_outline,
            title: 'Catatan Lokasi',
            description:
                'Akses truk lewat gang wantilan utara '
                '(lebar jalan 3.5 meter).',
            background: surfaceContainer,
          ),

          const SizedBox(height: 14),

          // TOMBOL AKSI
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (widget.mitraState != null) {
                        widget.mitraState!.rejectNewRequest();
                      } else {
                        setState(() => _localShowNewRequest = false);
                      }
                      showMessage('Permintaan berhasil ditolak.');
                    },
                    icon: const Icon(Icons.close, size: 19),
                    label: const Text('Tolak'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: surfaceHigh,
                      foregroundColor: errorColor,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (widget.mitraState != null) {
                        widget.mitraState!.acceptNewRequest();
                      } else {
                        setState(() {
                          _localShowNewRequest = false;
                          _localRequestAccepted = true;
                        });
                      }
                      setState(() {
                        selectedFilter = 2;
                      });
                      showMessage('Muatan berhasil diterima.');
                    },
                    icon: const Icon(Icons.check_circle, size: 19),
                    label: const Text('Terima Muatan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryContainer,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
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

  Widget buildSpecification({
    required IconData icon,
    required String label,
    required String value,
    required String description,
    bool isPrice = false,
  }) {
    return Container(
      height: 108,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: muted),
              const SizedBox(width: 4),
              Expanded(child: appText(label, size: 10, color: muted)),
            ],
          ),
          const SizedBox(height: 7),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: appText(
              value,
              size: 17,
              color: isPrice ? primary : onSurface,
              weight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          appText(description, size: 9, color: secondary),
        ],
      ),
    );
  }

  Widget buildInformation({
    required IconData icon,
    required String title,
    required String description,
    required Color background,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: secondary, size: 21),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                appText(title, size: 11, color: muted),
                const SizedBox(height: 3),
                appText(description, size: 12, weight: FontWeight.w600),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HEADER PERMINTAAN TERJADWAL
  Widget buildScheduledHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          appText('Permintaan Terjadwal', size: 17, weight: FontWeight.bold),
          appText(
            requestAccepted ? '3 Aktif' : '2 Aktif',
            size: 11,
            color: secondary,
            weight: FontWeight.bold,
          ),
        ],
      ),
    );
  }

  // KARTU PERMINTAAN TERJADWAL
  Widget buildScheduledCard({
    required String status,
    required String timeLabel,
    required String title,
    required String description,
    required String price,
    required String weight,
    required String schedule,
    required IconData statusIcon,
    required bool inRoute,
  }) {
    return card(
      radius: 16,
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: badge(
                  status,
                  background: inRoute ? surfaceHigh : secondaryContainer,
                  foreground: inRoute ? muted : primary,
                  icon: statusIcon,
                ),
              ),
              appText(
                timeLabel,
                size: 10,
                color: inRoute ? secondary : muted,
                weight: FontWeight.w600,
              ),
            ],
          ),

          const SizedBox(height: 13),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    appText(title, size: 15, weight: FontWeight.bold),
                    const SizedBox(height: 4),
                    appText(description, size: 11, color: muted),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  appText('Ritase', size: 10, color: muted),
                  const SizedBox(height: 3),
                  appText(
                    price,
                    size: 15,
                    color: primary,
                    weight: FontWeight.bold,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    buildChip(Icons.scale, weight),
                    buildChip(Icons.calendar_today, schedule),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  '/detail-penjemputan',
                  arguments: DetailPenjemputanArgs(
                    banjarShort: title,
                    locationTitle: 'Depo Organik $title',
                    weightText: weight,
                    statusText: '$status • $schedule',
                  ),
                ),
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: const BoxDecoration(
                    color: surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_right, color: primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: secondary),
          const SizedBox(width: 5),
          appText(text, size: 10, weight: FontWeight.w600),
        ],
      ),
    );
  }

  // BANNER PENUTUP
  Widget buildFooter() {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: surfaceContainer,
            child: Icon(Icons.spa, color: primary, size: 24),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tri Hita Karana & Lingkungan',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Setiap pengangkutan limbah canang mendukung '
                  'produksi kompos organik desa.',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final showPending = selectedFilter == 0 || selectedFilter == 1;

    final showAccepted = selectedFilter == 0 || selectedFilter == 2;

    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildFilters(),

                    if (showPending && showNewRequest) ...[
                      const SizedBox(height: 12),
                      buildNewRequest(),
                    ],

                    if (showAccepted) ...[
                      buildScheduledHeader(),

                      if (requestAccepted) ...[
                        buildScheduledCard(
                          status: 'Diterima - Baru',
                          timeLabel: 'Hari ini',
                          title: 'Banjar Taman, Ubud',
                          description: 'Limbah Canang & Upakara',
                          price: 'Rp 200.000',
                          weight: '850 kg',
                          schedule: '14:00 WITA',
                          statusIcon: Icons.task_alt,
                          inRoute: false,
                        ),
                        const SizedBox(height: 12),
                      ],

                      buildScheduledCard(
                        status: 'Diterima - Siap Dijadwalkan',
                        timeLabel: 'Besok Pagi',
                        title: 'Banjar Sambahan, Ubud',
                        description: 'Limbah Danyuh & Sarana Upakara',
                        price: 'Rp 200.000',
                        weight: '600 kg',
                        schedule: 'Besok, 09:00 WITA',
                        statusIcon: Icons.task_alt,
                        inRoute: false,
                      ),

                      const SizedBox(height: 12),

                      buildScheduledCard(
                        status: 'Dalam Rute Truk #02',
                        timeLabel: 'Hari ini',
                        title: 'Banjar Padangtegal Kaja',
                        description: 'Sisa Upacara Odalan Banjar',
                        price: 'Rp 250.000',
                        weight: '1.100 kg',
                        schedule: '16:30 WITA',
                        statusIcon: Icons.local_shipping,
                        inRoute: true,
                      ),
                    ],

                    if (!showPending && !showAccepted ||
                        (selectedFilter == 1 && !showNewRequest))
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 45),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.inbox_outlined,
                                size: 55,
                                color: muted.withValues(alpha: 0.4),
                              ),
                              const SizedBox(height: 10),
                              appText(
                                'Tidak ada permintaan',
                                size: 14,
                                color: muted,
                                weight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (selectedFilter == 0 || selectedFilter == 2)
                      buildFooter(),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? MitraBottomNavBar(selectedIndex: 1, onTap: _handleTabTap)
          : null,
    );
  }
}
