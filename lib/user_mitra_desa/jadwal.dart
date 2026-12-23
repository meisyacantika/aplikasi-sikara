import 'package:flutter/material.dart';

import 'beranda_mitra_page.dart';
import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';
import 'widgets/mitra_header.dart';

class JadwalPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final MitraSessionState? mitraState;

  const JadwalPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.mitraState,
  });

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  static const Color surface = MitraColors.surface;
  static const Color primary = MitraColors.primary;
  static const Color primaryContainer = MitraColors.primaryContainer;
  static const Color secondary = MitraColors.secondary;
  static const Color secondaryContainer = MitraColors.secondaryContainer;
  static const Color surfaceLow = MitraColors.surfaceLow;
  static const Color surfaceContainer = MitraColors.surfaceContainer;
  static const Color surfaceHigh = MitraColors.surfaceHigh;
  static const Color onSurface = MitraColors.onSurface;
  static const Color onVariant = MitraColors.muted;

  int selectedDate = 2;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 2) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaMitraPage(initialTab: index)),
    );
  }

  bool showDetail = false;
  String modalTitle = '';
  String modalTime = '';
  String modalDescription = '';
  String modalStatus = '';

  final List<Map<String, dynamic>> dates = [
    {
      'day': 'Sen',
      'number': '26',
      'summary': 'Senin, 26 Sep 2026 • 1 Jadwal Terkonfirmasi',
      'hasSchedule': true,
    },
    {
      'day': 'Sel',
      'number': '27',
      'summary': 'Selasa, 27 Sep 2026 • Tidak Ada Jadwal',
      'hasSchedule': false,
    },
    {
      'day': 'Rab',
      'number': '28',
      'summary': 'Rabu, 28 Sep 2026 • 2 Jadwal Terkonfirmasi',
      'hasSchedule': true,
    },
    {
      'day': 'Kam',
      'number': '29',
      'summary': 'Kamis, 29 Sep 2026 • 1 Jadwal Terjadwal',
      'hasSchedule': true,
    },
    {
      'day': 'Jum',
      'number': '30',
      'summary': 'Jumat, 30 Sep 2026 • Tidak Ada Jadwal',
      'hasSchedule': false,
    },
    {
      'day': 'Sab',
      'number': '1',
      'summary': 'Sabtu, 1 Okt 2026 • 3 Jadwal Terkonfirmasi',
      'hasSchedule': true,
    },
  ];

  String get selectedSummary => dates[selectedDate]['summary'];

  void openDetail({
    required String title,
    required String time,
    required String description,
    required String status,
  }) {
    setState(() {
      modalTitle = title;
      modalTime = time;
      modalDescription = description;
      modalStatus = status;
      showDetail = true;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCalendar(),
                        const SizedBox(height: 16),
                        _buildDaySummary(),
                        const SizedBox(height: 16),
                        _buildScheduleList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (showDetail) _buildDetailModal(),
        ],
      ),
      bottomNavigationBar: widget.showBottomNav
          ? MitraBottomNavBar(selectedIndex: 2, onTap: _handleTabTap)
          : null,
    );
  }

  // HEADER
  Widget _buildHeader() {
    return MitraHeaderBar(
      leadingIcon: Icons.compost,
      isOperationalActive: widget.mitraState?.isOpActive ?? true,
      showNotificationDot: widget.mitraState?.showNewRequest ?? true,
      onNotificationTap: () =>
          showMessage('2 jadwal pengangkutan aktif hari ini.'),
      onProfileTap: () => _handleTabTap(4),
    );
  }

  // CALENDAR
  Widget _buildCalendar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.07),
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_month, color: secondary, size: 22),
              const SizedBox(width: 9),
              const Text(
                'September 2026',
                style: TextStyle(
                  fontSize: 17,
                  color: onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              _calendarArrow(Icons.chevron_left),
              const SizedBox(width: 7),
              _calendarArrow(Icons.chevron_right),
            ],
          ),
          const SizedBox(height: 17),

          Row(
            children: List.generate(dates.length, (index) {
              final date = dates[index];
              final active = selectedDate == index;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        color: active ? primaryContainer : surfaceLow,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: active
                            ? [
                                BoxShadow(
                                  color: primary.withValues(alpha: 0.20),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [],
                      ),
                      child: Column(
                        children: [
                          Text(
                            date['day'],
                            style: TextStyle(
                              color: active
                                  ? const Color(0xFFC1F0A7)
                                  : onVariant,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            date['number'],
                            style: TextStyle(
                              color: active ? Colors.white : onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: date['hasSchedule']
                                  ? (active ? secondaryContainer : secondary)
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _calendarArrow(IconData icon) {
    return GestureDetector(
      onTap: () {
        showMessage('Perubahan bulan belum tersedia.');
      },
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: surfaceLow,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Icon(icon, color: onVariant, size: 21),
      ),
    );
  }

  // SUMMARY
  Widget _buildDaySummary() {
    return Row(
      children: [
        Expanded(
          child: Text(
            selectedSummary,
            style: const TextStyle(
              color: onSurface,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: surfaceContainer,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            children: [
              Icon(Icons.scale, color: secondary, size: 15),
              SizedBox(width: 5),
              Text(
                '1.950 kg',
                style: TextStyle(
                  color: onVariant,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // SCHEDULE LIST
  Widget _buildScheduleList() {
    if (selectedDate == 1 || selectedDate == 4) {
      return _buildEmptyState();
    }

    if (selectedDate == 0) {
      return _buildSingleSchedule();
    }

    if (selectedDate == 3) {
      return _buildSingleSchedule(secondDay: true);
    }

    if (selectedDate == 5) {
      return _buildThreeSchedule();
    }

    return Column(
      children: [
        _buildScheduleCard(
          time: '08:30 WITA',
          title: 'Balai Banjar Taman, Ubud',
          description: '850 kg • Limbah Canang & Upakara',
          status: 'Terkonfirmasi',
          confirmed: true,
          onDetail: () => openDetail(
            title: 'Balai Banjar Taman, Ubud',
            time: '08:30 WITA',
            description: '850 kg • Limbah Canang & Upakara',
            status: 'Terkonfirmasi',
          ),
          onNavigation: () {
            Navigator.of(context).pushNamed('/detail-penjemputan');
          },
        ),
        const SizedBox(height: 16),
        _buildScheduleCard(
          time: '14:00 WITA',
          title: 'Banjar Padangtegal Kaja',
          description: '1.100 kg • Sisa Upacara Odalan',
          status: 'Terjadwal',
          confirmed: false,
          onDetail: () => openDetail(
            title: 'Banjar Padangtegal Kaja',
            time: '14:00 WITA',
            description: '1.100 kg • Sisa Upacara Odalan',
            status: 'Terjadwal',
          ),
        ),
      ],
    );
  }

  Widget _buildSingleSchedule({bool secondDay = false}) {
    return _buildScheduleCard(
      time: secondDay ? '10:00 WITA' : '09:00 WITA',
      title: secondDay ? 'Banjar Padangtegal Kaja' : 'Banjar Sambahan, Ubud',
      description: secondDay
          ? '700 kg • Limbah Upacara'
          : '600 kg • Limbah Canang & Upakara',
      status: secondDay ? 'Terjadwal' : 'Terkonfirmasi',
      confirmed: !secondDay,
      onDetail: () => openDetail(
        title: secondDay ? 'Banjar Padangtegal Kaja' : 'Banjar Sambahan, Ubud',
        time: secondDay ? '10:00 WITA' : '09:00 WITA',
        description: secondDay
            ? '700 kg • Limbah Upacara'
            : '600 kg • Limbah Canang & Upakara',
        status: secondDay ? 'Terjadwal' : 'Terkonfirmasi',
      ),
    );
  }

  Widget _buildThreeSchedule() {
    return Column(
      children: [
        _buildScheduleCard(
          time: '08:00 WITA',
          title: 'Banjar Sambahan, Ubud',
          description: '600 kg • Limbah Canang',
          status: 'Terkonfirmasi',
          confirmed: true,
          onDetail: () => openDetail(
            title: 'Banjar Sambahan, Ubud',
            time: '08:00 WITA',
            description: '600 kg • Limbah Canang',
            status: 'Terkonfirmasi',
          ),
        ),
        const SizedBox(height: 16),
        _buildScheduleCard(
          time: '11:00 WITA',
          title: 'Banjar Taman, Ubud',
          description: '850 kg • Limbah Upakara',
          status: 'Terjadwal',
          confirmed: false,
          onDetail: () => openDetail(
            title: 'Banjar Taman, Ubud',
            time: '11:00 WITA',
            description: '850 kg • Limbah Upakara',
            status: 'Terjadwal',
          ),
        ),
        const SizedBox(height: 16),
        _buildScheduleCard(
          time: '15:00 WITA',
          title: 'Banjar Padangtegal Kaja',
          description: '500 kg • Sisa Upacara',
          status: 'Terjadwal',
          confirmed: false,
          onDetail: () => openDetail(
            title: 'Banjar Padangtegal Kaja',
            time: '15:00 WITA',
            description: '500 kg • Sisa Upacara',
            status: 'Terjadwal',
          ),
        ),
      ],
    );
  }

  // SCHEDULE CARD
  Widget _buildScheduleCard({
    required String time,
    required String title,
    required String description,
    required String status,
    required bool confirmed,
    required VoidCallback onDetail,
    VoidCallback? onNavigation,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.07),
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule,
                size: 19,
                color: confirmed ? primary : onVariant,
              ),
              const SizedBox(width: 7),
              Text(
                time,
                style: TextStyle(
                  color: confirmed ? primary : onVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              _statusBadge(status, confirmed),
            ],
          ),

          const SizedBox(height: 17),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: onSurface,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              const Icon(Icons.eco, color: secondary, size: 17),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  description,
                  style: const TextStyle(color: onVariant, fontSize: 12),
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: 40,
                child: ElevatedButton.icon(
                  onPressed: onDetail,
                  icon: const Icon(Icons.info_outline, size: 17),
                  label: const Text('Detail'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: surfaceContainer,
                    foregroundColor: onSurface,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
              ),

              if (onNavigation != null) ...[
                const SizedBox(width: 9),
                SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: onNavigation,
                    icon: const Icon(Icons.directions, size: 17),
                    label: const Text('Navigasi'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryContainer,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String text, bool confirmed) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: confirmed ? secondaryContainer : surfaceHigh,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            confirmed ? Icons.check_circle : Icons.event_note,
            size: 14,
            color: confirmed ? primary : onVariant,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              color: confirmed ? primary : onVariant,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // EMPTY STATE
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Column(
        children: [
          Icon(Icons.calendar_today_outlined, color: secondary, size: 42),
          SizedBox(height: 12),
          Text(
            'Tidak Ada Jadwal',
            style: TextStyle(
              color: onSurface,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Belum ada jadwal pengangkutan pada tanggal ini.',
            textAlign: TextAlign.center,
            style: TextStyle(color: onVariant, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // DETAIL MODAL
  Widget _buildDetailModal() {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              setState(() {
                showDetail = false;
              });
            },
            child: Container(color: const Color(0x8029332C)),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 84),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 25,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1DDD4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _statusBadge(
                            modalStatus,
                            modalStatus == 'Terkonfirmasi',
                          ),
                          const SizedBox(height: 10),
                          Text(
                            modalTitle,
                            style: const TextStyle(
                              color: onSurface,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '$modalTime • $modalDescription',
                            style: const TextStyle(
                              color: onVariant,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          showDetail = false;
                        });
                      },
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          color: surfaceContainer,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.close,
                          color: onVariant,
                          size: 19,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDnxABCY6Z9xJwcesh7iFsmWjGftxZmYlgnhpQ1jW-44nC3gKQgp16Ta9RnFfFffbqoUjNdp62bWhFObqpgYxEpGm7Eyn7Eby_RJBQ_Tbp3ZBLWC6qP8hxobxZwVKKYlIeesZL3jlefJJ0zLNapPjucZLuW5y_q1wvufaq5bZPdlJ_3LvKStw2b8DbtQEiJD61144df-D8uL0ZqZfzBrCEDKxpFCdGnpTzwx3XEgQU',
                    height: 145,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 145,
                        color: surfaceContainer,
                        child: const Icon(
                          Icons.image_outlined,
                          size: 40,
                          color: secondary,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        showDetail = false;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryContainer,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    child: const Text(
                      'Tutup',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


}
