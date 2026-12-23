import 'package:flutter/material.dart';

const Color primary = Color(0xFF103602);
const Color primaryContainer = Color(0xFF274D16);
const Color secondary = Color(0xFF2F6B0E);
const Color secondaryContainer = Color(0xFFAFF589);
const Color surface = Color(0xFFF1FCF3);
const Color surfaceLow = Color(0xFFEBF7ED);
const Color surfaceContainer = Color(0xFFE5F1E7);
const Color surfaceHigh = Color(0xFFE0EBE2);
const Color onSurface = Color(0xFF141E18);
const Color muted = Color(0xFF43493D);

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  bool isOpActive = true;
  int selectedIndex = 0;

  void toggleStatus() {
    setState(() {
      isOpActive = !isOpActive;
    });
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
            color: primaryContainer.withOpacity(0.07),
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
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.white.withOpacity(0.96),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.eco, color: primary),
          ),
          Row(
            children: [
              statusBadge('Siap Angkut', icon: Icons.circle),
              const SizedBox(width: 12),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications_none,
                      color: muted,
                      size: 25,
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 9,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              const CircleAvatar(
                radius: 17,
                backgroundColor: surfaceContainer,
                child: Icon(Icons.person, color: primary),
              ),
            ],
          ),
        ],
      ),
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
            color: primary.withOpacity(0.15),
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
              color: primary.withOpacity(0.5),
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
              onPressed: () {},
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
          const Text(
            'Rp 1.850.000',
            style: TextStyle(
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
                onPressed: () {},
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
                onPressed: () {},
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
                    color: surfaceLow.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              confirmed ? Icons.distance : Icons.info_outline,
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
                        onPressed: () {},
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

  // BOTTOM NAVIGATION
  Widget buildBottomNavigation() {
    final items = [
      {'icon': Icons.home, 'label': 'Beranda'},
      {'icon': Icons.assignment, 'label': 'Permintaan'},
      {'icon': Icons.event_available, 'label': 'Jadwal'},
      {'icon': Icons.account_balance_wallet, 'label': 'Saldo'},
      {'icon': Icons.storefront, 'label': 'Profil'},
    ];

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.97),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isSelected = selectedIndex == index;

          return InkWell(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: SizedBox(
              width: 65,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? secondaryContainer
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      items[index]['icon'] as IconData,
                      size: 22,
                      color: isSelected ? primary : muted,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    items[index]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      color: isSelected ? primary : muted,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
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
            buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildOperationalStatus(),
                    const SizedBox(height: 18),
                    buildNewRequest(),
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
            buildBottomNavigation(),
          ],
        ),
      ),
    );
  }
}
