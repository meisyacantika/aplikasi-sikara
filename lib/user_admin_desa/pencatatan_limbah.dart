import 'package:flutter/material.dart';

import 'dashboard_admin.dart';

/// Halaman pencatatan setoran limbah upakara (tab Catat) oleh Admin Desa.
/// Ditampilkan di dalam [DashboardAdminPage] ketika tab Catat dipilih.
class PencatatanLimbahPage extends StatefulWidget {
  const PencatatanLimbahPage({super.key});

  @override
  State<PencatatanLimbahPage> createState() => _PencatatanLimbahPageState();
}

class _PencatatanLimbahPageState extends State<PencatatanLimbahPage> {
  final TextEditingController _searchController = TextEditingController();

  int _selectedKramaIndex = 0;
  final Set<int> _selectedCategoryIndices = {0};
  double _weightKg = 5.5;
  bool _freePlastic = true;
  bool _incenseExtinguished = true;

  static const _kramaList = [
    _KramaData(
      initials: 'NP',
      name: 'Ni Putu Meisya Pradnya Dewi',
      shortName: 'Meisya Dewi',
      banjar: 'Banjar Taman Kelod',
      code: 'KRM-0482',
      currentPoints: 1250,
      tier: 'Krama Mula',
    ),
    _KramaData(
      initials: 'GO',
      name: 'I Gusti Ngurah Oka',
      shortName: 'Ngurah Oka',
      banjar: 'Banjar Taman Kaja',
      code: 'KRM-0317',
      currentPoints: 890,
      tier: 'Krama Aktif',
    ),
    _KramaData(
      initials: 'KW',
      name: 'I Ketut Wartawan',
      shortName: 'Ketut Wartawan',
      banjar: 'Banjar Taman Kangin',
      code: 'KRM-0209',
      currentPoints: 1640,
      tier: 'Krama Lestari',
    ),
  ];

  static const _categories = [
    _WasteCategory(
      icon: Icons.spa_outlined,
      title: 'Canang Sari & Banten Pelengkap',
      pointsPerKg: 20,
    ),
    _WasteCategory(
      icon: Icons.grass_rounded,
      title: 'Janur, Ron, Slepan & Dikelet',
      pointsPerKg: 15,
    ),
    _WasteCategory(
      icon: Icons.local_florist_outlined,
      title: 'Sisa Buah & Biji Upakara (Basah)',
      pointsPerKg: 25,
    ),
    _WasteCategory(
      icon: Icons.recycling_rounded,
      title: 'Dupa Padam & Abu Canang (Terpilah)',
      pointsPerKg: 10,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  double get _averageRatePerKg {
    if (_selectedCategoryIndices.isEmpty) return 0;
    final totalRate = _selectedCategoryIndices.fold<int>(
      0,
      (sum, index) => sum + _categories[index].pointsPerKg,
    );
    return totalRate / _selectedCategoryIndices.length;
  }

  int get _basePoints => (_weightKg * _averageRatePerKg).round();

  String get _rateSummaryLabel {
    final avg = _averageRatePerKg;
    final avgText =
        avg % 1 == 0 ? avg.toInt().toString() : avg.toStringAsFixed(1);
    if (_selectedCategoryIndices.length == 1) {
      return '$avgText Poin/kg';
    }
    return 'rata-rata $avgText Poin/kg (${_selectedCategoryIndices.length} kat.)';
  }

  void _toggleCategory(int index) {
    setState(() {
      if (_selectedCategoryIndices.contains(index)) {
        if (_selectedCategoryIndices.length == 1) {
          _showMessage('Minimal pilih 1 kategori jenis upakara.');
          return;
        }
        _selectedCategoryIndices.remove(index);
      } else {
        _selectedCategoryIndices.add(index);
      }
    });
  }

  int get _bonusPoints => (_freePlastic && _weightKg > 0) ? 15 : 0;

  int get _totalEarnedPoints => _basePoints + _bonusPoints;

  int get _newBalance =>
      _kramaList[_selectedKramaIndex].currentPoints + _totalEarnedPoints;

  int get _voucherValue => _totalEarnedPoints * 100;

  String _formatNumber(int value) {
    final text = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final fromEnd = text.length - i;
      buffer.write(text[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  String _formatWeight(double value) => value.toStringAsFixed(1);

  void _changeWeight(double delta) {
    setState(() {
      final next = (_weightKg + delta).clamp(0.0, 999.5);
      _weightKg = double.parse(next.toStringAsFixed(1));
    });
  }

  void _showMessage(String message) {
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

  void _showKramaPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SikaraColors.cardSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: SikaraColors.borderSubtle,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Pilih Krama / Warga',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                for (int i = 0; i < _kramaList.length; i++) ...[
                  _KramaChoiceTile(
                    krama: _kramaList[i],
                    isSelected: i == _selectedKramaIndex,
                    pointsFormatted: _formatNumber(_kramaList[i].currentPoints),
                    onTap: () {
                      setState(() => _selectedKramaIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                  if (i != _kramaList.length - 1) const SizedBox(height: 8),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedKrama = _kramaList[_selectedKramaIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const _PosHeaderCard(),
        const SizedBox(height: 18),
        _SectionHeader(
          step: '1',
          title: 'Identitas Krama / Warga',
          trailing: const Text(
            'Langkah 1/4',
            style: TextStyle(
              color: SikaraColors.secondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _SearchKramaBar(
          controller: _searchController,
          onScanTap: () => _showMessage('Membuka pemindai QR Krama...'),
        ),
        const SizedBox(height: 10),
        _SelectedKramaCard(
          krama: selectedKrama,
          pointsFormatted: _formatNumber(selectedKrama.currentPoints),
          onChangeTap: _showKramaPicker,
        ),
        const SizedBox(height: 18),
        _SectionHeader(
          step: '2',
          title: 'Klasifikasi Jenis Upakara',
          trailing: Text(
            '${_selectedCategoryIndices.length} Dipilih (Multi)',
            style: const TextStyle(
              color: SikaraColors.secondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _CategoryGrid(
          categories: _categories,
          selectedIndices: _selectedCategoryIndices,
          onToggle: _toggleCategory,
        ),
        const SizedBox(height: 18),
        const _SectionHeader(
          step: '3',
          title: 'Input Timbangan Berat Limbah',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.sensors_rounded,
                size: 14,
                color: SikaraColors.secondary,
              ),
              SizedBox(width: 4),
              Text(
                'IoT Terhubung',
                style: TextStyle(
                  color: SikaraColors.secondary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _WeightInputCard(
          weightText: _formatWeight(_weightKg),
          onTareTap: () => setState(() => _weightKg = 0.0),
          onDecrement: () => _changeWeight(-0.5),
          onIncrement: () => _changeWeight(0.5),
          onQuickAdd: _changeWeight,
        ),
        const SizedBox(height: 18),
        const _SectionHeader(
          step: '4',
          title: 'Pemeriksaan Kualitas (Pararem Adat)',
          trailing: Text(
            'Wajib Dicek',
            style: TextStyle(
              color: SikaraColors.secondary,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _QualityChecklistCard(
          freePlastic: _freePlastic,
          incenseExtinguished: _incenseExtinguished,
          onTogglePlastic: (value) => setState(() => _freePlastic = value),
          onToggleIncense: (value) =>
              setState(() => _incenseExtinguished = value),
        ),
        const SizedBox(height: 16),
        _LivePointSummaryCard(
          weightText: _formatWeight(_weightKg),
          rateLabel: _rateSummaryLabel,
          basePoints: _basePoints,
          bonusPoints: _bonusPoints,
          totalPoints: _totalEarnedPoints,
          newBalanceText: _formatNumber(_newBalance),
          voucherText: _formatNumber(_voucherValue),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              if (_weightKg <= 0) {
                _showMessage('Masukkan berat limbah terlebih dahulu.');
                return;
              }
              if (!_incenseExtinguished) {
                _showMessage(
                  'Pastikan dupa telah padam sempurna sebelum disimpan.',
                );
                return;
              }
              _showMessage('Data berhasil tersimpan');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: SikaraColors.primary,
              foregroundColor: Colors.white,
              elevation: 2,
              shadowColor: SikaraColors.primary.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: const Icon(Icons.receipt_long_outlined, size: 19),
            label: const Text(
              'Simpan & Beri Poin',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _PosHeaderCard extends StatelessWidget {
  const _PosHeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _catatCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: SikaraColors.pillHighlight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.eco_outlined,
                  color: SikaraColors.primary,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Catat Setoran Upakara',
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Penimbangan & Pemberian Poin Otomatis',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 7,
                      color: SikaraColors.secondary,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'POS\nAKTIF',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 9.5,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: SikaraColors.primary,
                ),
                SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Balai Banjar Taman',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: SikaraColors.neutral,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.badge_outlined,
                  size: 16,
                  color: SikaraColors.primary,
                ),
                SizedBox(width: 5),
                Text(
                  'I Made Suardana',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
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

class _SectionHeader extends StatelessWidget {
  final String step;
  final String title;
  final Widget trailing;

  const _SectionHeader({
    required this.step,
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: SikaraColors.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            step,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: SikaraColors.neutral,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 8),
        trailing,
      ],
    );
  }
}

class _SearchKramaBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onScanTap;

  const _SearchKramaBar({
    required this.controller,
    required this.onScanTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 6, top: 4, bottom: 4),
      decoration: BoxDecoration(
        color: SikaraColors.cardSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SikaraColors.borderSubtle),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: SikaraColors.mutedText,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(
                color: SikaraColors.neutral,
                fontSize: 12.5,
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Cari nama warga, No. HP, atau scan QR...',
                hintStyle: TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onScanTap,
            style: IconButton.styleFrom(
              backgroundColor: SikaraColors.tertiary,
              foregroundColor: SikaraColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.qr_code_scanner_rounded, size: 19),
          ),
        ],
      ),
    );
  }
}

class _KramaData {
  final String initials;
  final String name;
  final String shortName;
  final String banjar;
  final String code;
  final int currentPoints;
  final String tier;

  const _KramaData({
    required this.initials,
    required this.name,
    required this.shortName,
    required this.banjar,
    required this.code,
    required this.currentPoints,
    required this.tier,
  });
}

class _SelectedKramaCard extends StatelessWidget {
  final _KramaData krama;
  final String pointsFormatted;
  final VoidCallback onChangeTap;

  const _SelectedKramaCard({
    required this.krama,
    required this.pointsFormatted,
    required this.onChangeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _catatCardDecoration(),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: SikaraColors.pillHighlight,
                    child: Text(
                      krama.initials,
                      style: const TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 17,
                      height: 17,
                      decoration: BoxDecoration(
                        color: SikaraColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 10,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      krama.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 14.5,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text.rich(
                      TextSpan(
                        style: const TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11,
                        ),
                        children: [
                          TextSpan(text: '${krama.banjar}  •  '),
                          TextSpan(
                            text: krama.code,
                            style: const TextStyle(
                              color: SikaraColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              OutlinedButton.icon(
                onPressed: onChangeTap,
                style: OutlinedButton.styleFrom(
                  backgroundColor: SikaraColors.softSurface,
                  foregroundColor: SikaraColors.neutral,
                  side: const BorderSide(color: SikaraColors.borderSubtle),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.swap_horiz_rounded, size: 15),
                label: const Text(
                  'Ganti',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Saldo Poin Lestari Saat Ini',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            pointsFormatted,
                            style: const TextStyle(
                              color: SikaraColors.neutral,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            'Poin Banjar',
                            style: TextStyle(
                              color: SikaraColors.secondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: SikaraColors.pillHighlight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.workspace_premium_outlined,
                            size: 13,
                            color: SikaraColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            krama.tier,
                            style: const TextStyle(
                              color: SikaraColors.primary,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Status: Terverifikasi',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 10,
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

class _KramaChoiceTile extends StatelessWidget {
  final _KramaData krama;
  final bool isSelected;
  final String pointsFormatted;
  final VoidCallback onTap;

  const _KramaChoiceTile({
    required this.krama,
    required this.isSelected,
    required this.pointsFormatted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? SikaraColors.tertiary : SikaraColors.softSurface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected
                  ? SikaraColors.secondary
                  : SikaraColors.borderSubtle,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: SikaraColors.pillHighlight,
                child: Text(
                  krama.initials,
                  style: const TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      krama.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${krama.code} • $pointsFormatted Poin',
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isSelected
                    ? SikaraColors.primary
                    : SikaraColors.mutedText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WasteCategory {
  final IconData icon;
  final String title;
  final int pointsPerKg;

  const _WasteCategory({
    required this.icon,
    required this.title,
    required this.pointsPerKg,
  });
}

class _CategoryGrid extends StatelessWidget {
  final List<_WasteCategory> categories;
  final Set<int> selectedIndices;
  final ValueChanged<int> onToggle;

  const _CategoryGrid({
    required this.categories,
    required this.selectedIndices,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _CategoryTile(
                category: categories[0],
                isSelected: selectedIndices.contains(0),
                onTap: () => onToggle(0),
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: _CategoryTile(
                category: categories[1],
                isSelected: selectedIndices.contains(1),
                onTap: () => onToggle(1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        Row(
          children: [
            Expanded(
              child: _CategoryTile(
                category: categories[2],
                isSelected: selectedIndices.contains(2),
                onTap: () => onToggle(2),
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: _CategoryTile(
                category: categories[3],
                isSelected: selectedIndices.contains(3),
                onTap: () => onToggle(3),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final _WasteCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? SikaraColors.primary : SikaraColors.cardSurface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(13),
          constraints: const BoxConstraints(minHeight: 126),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: isSelected
                ? null
                : Border.all(color: SikaraColors.borderSubtle),
            boxShadow: [
              BoxShadow(
                color: SikaraColors.primary.withValues(
                  alpha: isSelected ? 0.16 : 0.04,
                ),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.16)
                          : SikaraColors.tertiary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      category.icon,
                      size: 19,
                      color: isSelected ? Colors.white : SikaraColors.primary,
                    ),
                  ),
                  if (isSelected)
                    Container(
                      width: 21,
                      height: 21,
                      decoration: const BoxDecoration(
                        color: SikaraColors.badgeBright,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: SikaraColors.neutral,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                category.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected ? Colors.white : SikaraColors.neutral,
                  fontSize: 12,
                  height: 1.25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.16)
                      : SikaraColors.pillHighlight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '+${category.pointsPerKg} Poin/kg',
                  style: TextStyle(
                    color: isSelected
                        ? SikaraColors.tertiary
                        : SikaraColors.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeightInputCard extends StatelessWidget {
  final String weightText;
  final VoidCallback onTareTap;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final ValueChanged<double> onQuickAdd;

  const _WeightInputCard({
    required this.weightText,
    required this.onTareTap,
    required this.onDecrement,
    required this.onIncrement,
    required this.onQuickAdd,
  });

  static const _quickValues = [
    (0.5, '+0.5'),
    (1.0, '+1 kg'),
    (2.0, '+2 kg'),
    (5.0, '+5 kg'),
    (10.0, '+10 kg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _catatCardDecoration(),
      child: Column(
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
                  'Timbangan Balai Banjar #02',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: onTareTap,
                style: OutlinedButton.styleFrom(
                  backgroundColor: SikaraColors.softSurface,
                  foregroundColor: SikaraColors.neutral,
                  side: const BorderSide(color: SikaraColors.borderSubtle),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 30),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 14),
                label: const Text(
                  'Tare (0.0)',
                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              color: SikaraColors.tertiary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                _WeightStepButton(
                  icon: Icons.remove_rounded,
                  onTap: onDecrement,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            weightText,
                            style: const TextStyle(
                              color: SikaraColors.neutral,
                              fontSize: 40,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'kg',
                            style: TextStyle(
                              color: SikaraColors.secondary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        'Presisi Sensor Digital (±0.05 kg)',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
                _WeightStepButton(
                  icon: Icons.add_rounded,
                  onTap: onIncrement,
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          Row(
            children: List.generate(_quickValues.length, (index) {
              final item = _quickValues[index];
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == _quickValues.length - 1 ? 0 : 6,
                  ),
                  child: Material(
                    color: SikaraColors.softSurface,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      onTap: () => onQuickAdd(item.$1),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: SikaraColors.borderSubtle),
                        ),
                        child: Text(
                          item.$2,
                          style: const TextStyle(
                            color: SikaraColors.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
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
}

class _WeightStepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _WeightStepButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: SikaraColors.borderSubtle),
          ),
          child: Icon(icon, color: SikaraColors.neutral, size: 22),
        ),
      ),
    );
  }
}

class _QualityChecklistCard extends StatelessWidget {
  final bool freePlastic;
  final bool incenseExtinguished;
  final ValueChanged<bool> onTogglePlastic;
  final ValueChanged<bool> onToggleIncense;

  const _QualityChecklistCard({
    required this.freePlastic,
    required this.incenseExtinguished,
    required this.onTogglePlastic,
    required this.onToggleIncense,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: _catatCardDecoration(),
      child: Column(
        children: [
          _CheckRow(
            value: freePlastic,
            title: 'Bebas Kresek, Mika Plastik & Hekter/Stapler',
            subtitle: 'Memenuhi syarat bahan kompos organik kualitas A',
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: SikaraColors.pillHighlight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                '+15 Bonus',
                style: TextStyle(
                  color: SikaraColors.primary,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            onChanged: onTogglePlastic,
          ),
          const SizedBox(height: 10),
          _CheckRow(
            value: incenseExtinguished,
            title: 'Dupa Padam Sempurna (Aman Bara Api)',
            subtitle: 'Mencegah insiden kebakaran bak tampung banjar',
            trailing: const Icon(
              Icons.local_fire_department_outlined,
              size: 18,
              color: SikaraColors.mutedText,
            ),
            onChanged: onToggleIncense,
          ),
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  final bool value;
  final String title;
  final String subtitle;
  final Widget trailing;
  final ValueChanged<bool> onChanged;

  const _CheckRow({
    required this.value,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SikaraColors.softSurface,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: () => onChanged(!value),
        borderRadius: BorderRadius.circular(13),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: value,
                  activeColor: SikaraColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  side: const BorderSide(color: SikaraColors.mutedText),
                  onChanged: (checked) => onChanged(checked ?? false),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 12.5,
                        height: 1.25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _LivePointSummaryCard extends StatelessWidget {
  final String weightText;
  final String rateLabel;
  final int basePoints;
  final int bonusPoints;
  final int totalPoints;
  final String newBalanceText;
  final String voucherText;

  const _LivePointSummaryCard({
    required this.weightText,
    required this.rateLabel,
    required this.basePoints,
    required this.bonusPoints,
    required this.totalPoints,
    required this.newBalanceText,
    required this.voucherText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            SikaraColors.primary,
            Color(0xFF366820),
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
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.calculate_outlined,
                color: SikaraColors.badgeBright,
                size: 19,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Kalkulasi Poin Masuk',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'LIVE AUTO',
                  style: TextStyle(
                    color: SikaraColors.badgeBright,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  '$weightText kg × $rateLabel',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SikaraColors.tertiary,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '+$basePoints Poin',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text(
                    'Bonus Pemilahan Bersih Banjar',
                    style: TextStyle(
                      color: SikaraColors.tertiary,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.stars_rounded,
                    size: 13,
                    color: SikaraColors.badgeBright,
                  ),
                ],
              ),
              Text(
                '+$bonusPoints Poin',
                style: const TextStyle(
                  color: SikaraColors.badgeBright,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 11),
            child: Divider(height: 1, color: Colors.white24),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Poin Diberikan',
                      style: TextStyle(
                        color: SikaraColors.tertiary,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '+$totalPoints',
                          style: const TextStyle(
                            color: SikaraColors.badgeBright,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          'Poin Baru',
                          style: TextStyle(
                            color: SikaraColors.tertiary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Akumulasi Saldo Baru',
                    style: TextStyle(
                      color: SikaraColors.tertiary,
                      fontSize: 10.5,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '$newBalanceText Poin',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.card_giftcard_rounded,
                  color: SikaraColors.badgeBright,
                  size: 18,
                ),
                const SizedBox(width: 9),
                const Text(
                  'Nilai Manfaat Ekonomi:',
                  style: TextStyle(
                    color: SikaraColors.tertiary,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Setara Rp $voucherText voucher kompos',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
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

BoxDecoration _catatCardDecoration() {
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
