import 'package:flutter/material.dart';

import 'beranda_krama_page.dart';
import 'state/warga_state.dart';
import 'widgets/warga_bottom_nav.dart';

class PoinLestariPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final WargaSessionState? wargaState;

  const PoinLestariPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.wargaState,
  });

  @override
  State<PoinLestariPage> createState() => _PoinLestariPageState();
}

class _PoinLestariPageState extends State<PoinLestariPage> {
  final Color primary = const Color(0xFF103602);
  final Color secondary = const Color(0xFF2F6B0E);
  final Color background = const Color(0xFFF1FCF3);
  final Color lightGreen = const Color(0xFFEBF7ED);

  int _localPoints = 1250;
  final int _localEarned = 1650;
  int _localSpent = 400;
  String selectedFilter = 'Semua';

  int get _points => widget.wargaState?.currentPoints ?? _localPoints;
  int get _earned => widget.wargaState?.earnedTotal ?? _localEarned;
  int get _spent => widget.wargaState?.spentTotal ?? _localSpent;
  List<Map<String, dynamic>> get _txList =>
      widget.wargaState?.transactions ?? transactions;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 3) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaKramaPage(initialTab: index)),
    );
  }

  final List<Map<String, dynamic>> rewards = [
    {
      'name': 'Voucher Pupuk Kompos Organik 5kg',
      'description': 'Hasil olah banjar krama',
      'category': 'Organik',
      'points': 200,
      'icon': Icons.grass,
      'color': Color(0xFF2F6B0E),
    },
    {
      'name': 'Dupa Herbal Alami 1 Ikat',
      'description': 'Aroma kayu cendana bali',
      'category': 'Upakara',
      'points': 150,
      'icon': Icons.spa,
      'color': Color(0xFF95D870),
    },
    {
      'name': 'Voucher Sembako Koperasi Rp 20.000',
      'description': 'Banjar Taman Ubud',
      'category': 'Koperasi',
      'points': 1000,
      'icon': Icons.shopping_basket,
      'color': Color(0xFF8A967E),
    },
    {
      'name': 'Bibit Bunga Gumitir & Jepun',
      'description': '2 polybag siap tanam',
      'category': 'Tanaman',
      'points': 100,
      'icon': Icons.local_florist,
      'color': Color(0xFF95D870),
    },
  ];

  final List<Map<String, dynamic>> transactions = [
    {
      'name': 'Setor Canang Sari (4.5 kg)',
      'location': 'Balai Banjar Taman',
      'date': '27 Sep 2026, 09:15 WITA',
      'points': 90,
      'type': 'Masuk',
      'status': 'Berhasil',
      'icon': Icons.eco,
    },
    {
      'name': 'Bonus Partisipasi Purnama',
      'location': 'Purnama Kadasa Ubud',
      'date': '24 Sep 2026, 18:00 WITA',
      'points': 50,
      'type': 'Masuk',
      'status': 'Bonus Banjar',
      'icon': Icons.stars,
    },
    {
      'name': 'Tukar Pupuk Kompos Organik 5kg',
      'location': 'Koperasi Banjar Taman',
      'date': '18 Sep 2026, 11:20 WITA',
      'points': -200,
      'type': 'Penukaran',
      'status': 'Selesai Ambil',
      'icon': Icons.shopping_cart_checkout,
    },
    {
      'name': 'Setor Sisa Janur & Ron (8.0 kg)',
      'location': 'TPS3R Pura Desa Ubud',
      'date': '12 Sep 2026, 16:45 WITA',
      'points': 120,
      'type': 'Masuk',
      'status': 'Berhasil',
      'icon': Icons.eco,
    },
  ];

  List<Map<String, dynamic>> get filteredTransactions {
    final source = _txList;
    if (selectedFilter == 'Semua') return source;

    return source.where((item) {
      if (selectedFilter == 'Masuk') {
        return item['type'] == 'Masuk';
      }
      return item['type'] == 'Penukaran';
    }).toList();
  }

  String formatPoints(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  void redeemReward(Map<String, dynamic> reward) {
    final int cost = reward['points'];

    if (_points < cost) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Poin Anda tidak mencukupi untuk item ini.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Konfirmasi Penukaran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(reward['name']),
            const SizedBox(height: 12),
            Text(
              'Biaya: ${formatPoints(cost)} Poin',
              style: TextStyle(color: secondary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              'Saldo setelah ditukar: ${formatPoints(_points - cost)} poin',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (widget.wargaState != null) {
                widget.wargaState!.redeemReward(reward);
              } else {
                setState(() {
                  _localPoints -= cost;
                  _localSpent += cost;
                  transactions.insert(0, {
                    'name': 'Tukar ${reward['name']}',
                    'location': 'Koperasi Banjar Taman',
                    'date': 'Baru saja',
                    'points': -cost,
                    'type': 'Penukaran',
                    'status': 'Menunggu Pengambilan',
                    'icon': Icons.shopping_cart_checkout,
                  });
                });
              }

              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Berhasil menukar ${reward['name']}!'),
                  backgroundColor: secondary,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Ya, Tukar'),
          ),
        ],
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      color: background,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _handleTabTap(4),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.person, color: primary, size: 28),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'SIKARA',
                      style: TextStyle(
                        color: primary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFAFF589),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'KRAMA',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: secondary),
                    const SizedBox(width: 3),
                    const Expanded(
                      child: Text(
                        'Desa Adat Ubud • Banjar Taman',
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Poin Lestari berlaku selamanya dan dapat ditukar kapan saja.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications_outlined),
              ),
              Positioned(
                right: 7,
                top: 6,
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
                      style: TextStyle(color: Colors.white, fontSize: 9),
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

  Widget buildPointsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.spa, color: const Color(0xFFAFF589), size: 19),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'DOMPET LESTARI KRAMA',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFAFF589),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.verified, size: 12, color: Color(0xFF072100)),
                    SizedBox(width: 4),
                    Text(
                      'Terverifikasi Banjar',
                      style: TextStyle(
                        color: Color(0xFF072100),
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Total Poin Lestari',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatPoints(_points),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 7),
              const Padding(
                padding: EdgeInsets.only(bottom: 7),
                child: Text(
                  'Poin',
                  style: TextStyle(
                    color: Color(0xFFAFF589),
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                _balanceItem('Diperoleh', '+${formatPoints(_earned)}'),
                _balanceItem('Digunakan', '-${formatPoints(_spent)}'),
                _balanceItem('Kedaluwarsa', 'Selamanya'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _balanceItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFAFF589),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPolicy() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: Color(0xFFAFF589),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lightbulb_outline,
              color: Color(0xFF072100),
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kebijakan Poin Desa Adat',
                  style: TextStyle(
                    color: Color(0xFF2F6B0E),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Nilai konversi poin dikelola dan diverifikasi secara mandiri oleh Admin Desa Adat Ubud berdasarkan APBDes & hasil olah kompos banjar.',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: secondary, size: 23),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
        if (title == 'Tukar Poin Desa')
          TextButton(
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (sheetContext) => SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Semua Katalog Penukaran Poin',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        for (final reward in rewards)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              backgroundColor: lightGreen,
                              child: Icon(
                                reward['icon'] as IconData,
                                color: primary,
                              ),
                            ),
                            title: Text(
                              reward['name'] as String,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${formatPoints(reward['points'] as int)} Poin',
                              style: TextStyle(color: secondary, fontSize: 12),
                            ),
                            trailing: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(sheetContext);
                                redeemReward(reward);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Tukar'),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
            child: Text(
              'Semua Katalog ›',
              style: TextStyle(
                color: secondary,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
      ],
    );
  }

  Widget buildRewardCard(Map<String, dynamic> reward) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: primary.withValues(alpha: 0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 112,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: lightGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(reward['icon'], size: 52, color: reward['color']),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    reward['category'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            reward['name'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            reward['description'],
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
          const Spacer(),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                formatPoints(reward['points']),
                style: TextStyle(
                  color: secondary,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(width: 4),
              const Text('Poin', style: TextStyle(fontSize: 10)),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton.icon(
              onPressed: () => redeemReward(reward),
              icon: const Icon(Icons.shopping_bag, size: 16),
              label: const Text(
                'Tukar',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFilter() {
    final filters = ['Semua', 'Masuk', 'Penukaran'];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F1E7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: filters.map((filter) {
          final selected = selectedFilter == filter;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => selectedFilter = filter);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  filter == 'Masuk'
                      ? 'Masuk (+)'
                      : filter == 'Penukaran'
                      ? 'Penukaran (-)'
                      : filter,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: selected ? primary : Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget buildTransaction(Map<String, dynamic> transaction) {
    final bool incoming = transaction['points'] > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [BoxShadow(color: primary.withValues(alpha: 0.04), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: incoming ? lightGreen : const Color(0xFFE0EBE2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              transaction['icon'],
              color: incoming ? secondary : Colors.black54,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction['name'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  transaction['location'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction['date'],
                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${incoming ? '+' : ''}${formatPoints(transaction['points'])} Poin',
                style: TextStyle(
                  fontSize: 12,
                  color: incoming ? secondary : Colors.black87,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: incoming ? const Color(0xFFAFF589) : lightGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  transaction['status'],
                  style: TextStyle(
                    color: incoming ? primary : Colors.black54,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTransactionList() {
    final items = filteredTransactions;

    if (items.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 35),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(Icons.filter_list_off, size: 40, color: Colors.grey.shade400),
            const SizedBox(height: 10),
            const Text(
              'Tidak ada mutasi ditemukan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text(
              'Belum ada aktivitas pada kategori filter ini.',
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
      );
    }

    return Column(children: items.map(buildTransaction).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildPointsCard(),
                    const SizedBox(height: 16),
                    buildPolicy(),
                    const SizedBox(height: 22),
                    buildSectionTitle('Tukar Poin Desa', Icons.redeem),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 330,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: rewards.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) =>
                            buildRewardCard(rewards[index]),
                      ),
                    ),
                    const SizedBox(height: 18),
                    buildSectionTitle('Riwayat Mutasi Poin', Icons.history),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5F1E7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Bulan Ini',
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    buildFilter(),
                    const SizedBox(height: 12),
                    buildTransactionList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? WargaBottomNavBar(selectedIndex: 3, onTap: _handleTabTap)
          : null,
    );
  }
}
