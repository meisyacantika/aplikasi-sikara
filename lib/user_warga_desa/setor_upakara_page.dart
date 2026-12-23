import 'package:flutter/material.dart';

import 'beranda_krama_page.dart';
import 'state/warga_state.dart';
import 'widgets/warga_bottom_nav.dart';

class SetorUpakaraPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final WargaSessionState? wargaState;

  const SetorUpakaraPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.wargaState,
  });

  @override
  State<SetorUpakaraPage> createState() => _SetorUpakaraPageState();
}

class _SetorUpakaraPageState extends State<SetorUpakaraPage> {
  final Color primary = const Color(0xFF103602);
  final Color secondary = const Color(0xFF2F6B0E);
  final Color background = const Color(0xFFF1FCF3);
  final Color surface = Colors.white;
  final Color lightGreen = const Color(0xFFEBF7ED);

  int selectedCategory = 0;
  double weight = 4.5;
  String unit = 'kg';

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 2) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaKramaPage(initialTab: index)),
    );
  }

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Canang Sari & Banten Pelengkap',
      'description':
          'Bunga, janur, canang sisa persembahyangan (tanpa plastik/stapler)',
      'rate': 20,
      'icon': Icons.local_florist,
      'badge': 'Terbanyak',
    },
    {
      'name': 'Daun Pisang, Ron & Janur Batangan',
      'description': 'Sisa pengerjaan tapih, banten suci, kelapa & danyuh',
      'rate': 15,
      'icon': Icons.forest,
      'badge': '',
    },
    {
      'name': 'Sisa Buah & Biji Upakara',
      'description':
          'Pisang, apel, jeruk persembahan yang mulai matang/membusuk',
      'rate': 25,
      'icon': Icons.apple,
      'badge': '',
    },
  ];

  final List<String> requirements = [
    'Sudah dipisahkan dari kantong plastik & mika',
    'Dupa telah padam sempurna tanpa bara api',
    'Bebas dari staples atau kawat besi',
  ];

  final List<bool> checkedRequirements = [true, true, true];

  int get currentRate => categories[selectedCategory]['rate'];

  double get multiplier => unit == 'karung' ? 12 : 1;

  int get totalPoints => (weight * multiplier * currentRate).round();

  void changeWeight(double amount) {
    setState(() {
      weight = (weight + amount).clamp(0.5, 999);
    });
  }

  void changeUnit(String newUnit) {
    setState(() {
      unit = newUnit;
    });
  }

  void showConfirmation() {
    if (!checkedRequirements.every((item) => item)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon periksa semua ketentuan pemilahan.'),
        ),
      );
      return;
    }

    final earnedPoints = totalPoints;
    final categoryName = categories[selectedCategory]['name'] as String;
    final weightValue = weight;
    final weightKg = weight * multiplier;
    final unitLabel = unit;

    widget.wargaState?.recordDeposit(
      categoryName: categoryName,
      weightValue: weightValue,
      unitLabel: unitLabel,
      weightKg: weightKg,
      points: earnedPoints,
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        icon: Icon(Icons.check_circle, color: secondary, size: 48),
        title: const Text('Setoran Berhasil Dicatat!'),
        content: Text(
          'Setoran di ${widget.wargaState?.activeDropPointName ?? 'Balai Banjar Taman'} tercatat.\n'
          'Anda memperoleh +$earnedPoints Poin Lestari.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _handleTabTap(3);
            },
            child: Text('Lihat Poin', style: TextStyle(color: secondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Selesai',
              style: TextStyle(color: primary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title, {String? subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
      ],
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
                          color: Color(0xFF072100),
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
                    const Icon(Icons.arrow_drop_down, size: 18),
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
                      content: Text('Drop point buka hingga 18:00 WITA.'),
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

  Widget buildProgress() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: primary.withValues(alpha: 0.05), blurRadius: 12),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ALUR PENYETORAN  •  Langkah 2 dari 3',
                style: TextStyle(
                  color: secondary,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '65% Selesai',
                style: TextStyle(
                  color: primary,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _stepItem('1', 'Titik Kumpul', true),
              Expanded(child: Divider(color: secondary, thickness: 2)),
              _stepItem('2', 'Jenis Upakara', true, active: true),
              Expanded(child: Divider(color: Colors.grey.shade300)),
              _stepItem('3', 'Konfirmasi', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepItem(
    String number,
    String label,
    bool completed, {
    bool active = false,
  }) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: completed
                ? (active ? primary : secondary)
                : Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: active
                ? const Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : Icon(
                    completed ? Icons.check : Icons.circle,
                    color: completed ? Colors.white : Colors.grey,
                    size: 17,
                  ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: active ? primary : Colors.grey,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFAFF589).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.temple_hindu, color: secondary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Lokasi Penyetoran Aktif',
                  style: TextStyle(
                    color: Color(0xFF2F6B0E),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.wargaState?.activeDropPointName ??
                      'Balai Banjar Taman',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Petugas: ${widget.wargaState?.activeDropPointOfficer ?? 'I Made Wirata'}',
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _handleTabTap(1),
            child: Text(
              'Ubah',
              style: TextStyle(color: primary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryCard(int index) {
    final category = categories[index];
    final selected = selectedCategory == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedCategory = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? secondary : Colors.transparent,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(color: primary.withValues(alpha: 0.05), blurRadius: 10),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFAFF589) : lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                category['icon'],
                color: selected ? primary : Colors.grey.shade700,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      Text(
                        category['name'],
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (category['badge'] != '')
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            category['badge'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category['description'],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.stars, color: secondary, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '+${category['rate']} Poin / kg',
                        style: TextStyle(
                          color: secondary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              selected ? Icons.check_circle : Icons.circle_outlined,
              color: selected ? secondary : Colors.grey.shade300,
              size: 23,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildWeightSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: primary.withValues(alpha: 0.05), blurRadius: 12),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Perkiraan Berat / Volume',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: lightGreen,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [_unitButton('kg'), _unitButton('karung')],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _weightButton(Icons.remove, () => changeWeight(-0.5)),
                Column(
                  children: [
                    Text(
                      weight % 1 == 0
                          ? weight.toStringAsFixed(0)
                          : weight.toStringAsFixed(1),
                      style: TextStyle(
                        color: primary,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      unit,
                      style: TextStyle(
                        color: secondary,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                _weightButton(Icons.add, () => changeWeight(0.5), filled: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [1.0, 2.5, 5.0, 10.0].map((value) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: InkWell(
                    onTap: () => changeWeight(value),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F1E7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '+${value % 1 == 0 ? value.toInt() : value} kg',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFAFF589),
                  child: Icon(Icons.auto_awesome, color: Color(0xFF072100)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ESTIMASI PEROLEHAN',
                        style: TextStyle(
                          color: Color(0xFFA6D38D),
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '+$totalPoints Poin Lestari',
                        style: const TextStyle(
                          color: Color(0xFFAFF589),
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Rp ${(totalPoints * 100).toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _unitButton(String value) {
    final selected = unit == value;

    return GestureDetector(
      onTap: () => changeUnit(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black54,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _weightButton(
    IconData icon,
    VoidCallback onPressed, {
    bool filled = false,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: filled ? primary : surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5),
          ],
        ),
        child: Icon(icon, color: filled ? Colors.white : primary, size: 24),
      ),
    );
  }

  Widget buildRequirements() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified, color: secondary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Ketentuan Kesucian & Pemilahan Banjar',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Pastikan sisa upakara mematuhi tata kelola organik Tri Hita Karana:',
            style: TextStyle(fontSize: 11, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          ...List.generate(requirements.length, (index) {
            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: secondary,
              value: checkedRequirements[index],
              title: Text(
                requirements[index],
                style: const TextStyle(fontSize: 12),
              ),
              onChanged: (value) {
                setState(() {
                  checkedRequirements[index] = value ?? false;
                });
              },
            );
          }),
        ],
      ),
    );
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
                    buildProgress(),
                    const SizedBox(height: 16),
                    buildLocationCard(),
                    const SizedBox(height: 22),
                    sectionTitle(
                      'Pilih Kategori Upakara',
                      subtitle: 'Pilih jenis sisa ritual',
                    ),
                    const SizedBox(height: 12),
                    ...List.generate(
                      categories.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: buildCategoryCard(index),
                      ),
                    ),
                    const SizedBox(height: 10),
                    buildWeightSection(),
                    const SizedBox(height: 18),
                    buildRequirements(),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: showConfirmation,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Konfirmasi & Catat Setoran',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 19),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.savings, color: secondary, size: 16),
                        const SizedBox(width: 5),
                        const Text(
                          'Poin akan langsung masuk ke dompet SIKARA Anda',
                          style: TextStyle(fontSize: 10, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? WargaBottomNavBar(selectedIndex: 2, onTap: _handleTabTap)
          : null,
    );
  }
}
