import 'package:flutter/material.dart';

import '../core/theme/sikara_colors.dart';
import '../core/utils/formatters.dart';
import '../core/widgets/sikara_ui.dart';
import 'data/admin_mock_data.dart';
import 'widgets/pencatatan/pencatatan_form_widgets.dart';
import 'widgets/pencatatan/pencatatan_weight_widgets.dart';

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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  double get _averageRatePerKg {
    if (_selectedCategoryIndices.isEmpty) return 0;
    final totalRate = _selectedCategoryIndices.fold<int>(
      0,
      (sum, index) => sum + adminWasteCategories[index].pointsPerKg,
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
      adminKramaList[_selectedKramaIndex].currentPoints + _totalEarnedPoints;

  int get _voucherValue => _totalEarnedPoints * 100;

  String _formatWeight(double value) => value.toStringAsFixed(1);

  void _changeWeight(double delta) {
    setState(() {
      final next = (_weightKg + delta).clamp(0.0, 999.5);
      _weightKg = double.parse(next.toStringAsFixed(1));
    });
  }

  void _showMessage(String message) => showSikaraSnackBar(context, message);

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
                const SikaraSheetHandle(),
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
                for (int i = 0; i < adminKramaList.length; i++) ...[
                  KramaChoiceTile(
                    krama: adminKramaList[i],
                    isSelected: i == _selectedKramaIndex,
                    pointsFormatted: formatNumber(
                      adminKramaList[i].currentPoints,
                    ),
                    onTap: () {
                      setState(() => _selectedKramaIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                  if (i != adminKramaList.length - 1) const SizedBox(height: 8),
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
    final selectedKrama = adminKramaList[_selectedKramaIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const PosHeaderCard(),
        const SizedBox(height: 18),
        const SectionHeader(
          step: '1',
          title: 'Identitas Krama / Warga',
          trailing: Text(
            'Langkah 1/4',
            style: TextStyle(
              color: SikaraColors.secondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SearchKramaBar(
          controller: _searchController,
          onScanTap: () => _showMessage('Membuka pemindai QR Krama...'),
        ),
        const SizedBox(height: 10),
        SelectedKramaCard(
          krama: selectedKrama,
          pointsFormatted: formatNumber(selectedKrama.currentPoints),
          onChangeTap: _showKramaPicker,
        ),
        const SizedBox(height: 18),
        SectionHeader(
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
        CategoryGrid(
          categories: adminWasteCategories,
          selectedIndices: _selectedCategoryIndices,
          onToggle: _toggleCategory,
        ),
        const SizedBox(height: 18),
        const SectionHeader(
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
        WeightInputCard(
          weightText: _formatWeight(_weightKg),
          onTareTap: () => setState(() => _weightKg = 0.0),
          onDecrement: () => _changeWeight(-0.5),
          onIncrement: () => _changeWeight(0.5),
          onQuickAdd: _changeWeight,
        ),
        const SizedBox(height: 18),
        const SectionHeader(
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
        QualityChecklistCard(
          freePlastic: _freePlastic,
          incenseExtinguished: _incenseExtinguished,
          onTogglePlastic: (value) => setState(() => _freePlastic = value),
          onToggleIncense: (value) =>
              setState(() => _incenseExtinguished = value),
        ),
        const SizedBox(height: 16),
        LivePointSummaryCard(
          weightText: _formatWeight(_weightKg),
          rateLabel: _rateSummaryLabel,
          basePoints: _basePoints,
          bonusPoints: _bonusPoints,
          totalPoints: _totalEarnedPoints,
          newBalanceText: formatNumber(_newBalance),
          voucherText: formatNumber(_voucherValue),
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
