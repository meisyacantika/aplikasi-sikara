import 'package:flutter/material.dart';

import 'dashboard_admin.dart';

/// Halaman daftar & pemesanan penjemputan (Pickup) oleh Admin Desa.
/// Dapat ditampilkan langsung di dalam [DashboardAdminPage] pada tab Pickup.
class PickupPage extends StatefulWidget {
  final VoidCallback? onProceedToPayment;

  const PickupPage({
    super.key,
    this.onProceedToPayment,
  });

  @override
  State<PickupPage> createState() => _PickupPageState();
}

class _PickupPageState extends State<PickupPage> {
  int _selectedFleetIndex = 0; // 0 = 1 Ritase, 1 = 2 Ritase
  int _selectedDateIndex = 1; // 0 = Hari Ini, 1 = Besok, 2 = Lusa
  int _selectedMitraIndex = 0;

  late final TextEditingController _notesController;

  static const _fleetOptions = [
    _FleetOption(
      title: '1 Ritase Truk Engkel',
      capacity: 'Kapasitas maks 1.500 kg (4 m³ volume)',
      price: 200000,
      unit: '/ ritase',
      ritaseLabel: '1 Ritase',
      recommended: true,
    ),
    _FleetOption(
      title: '2 Ritase Truk (Bertahap)',
      capacity: 'Kapasitas hingga 3.000 kg (Pembersihan Total)',
      price: 400000,
      unit: '/ 2 ritase',
      ritaseLabel: '2 Ritase',
      recommended: false,
    ),
  ];

  static const _dateOptions = [
    _DateOption(
      label: 'Hari Ini',
      subLabel: 'Sore 16:00',
      sessionTitle: 'Sore: 16:00 – 17:30 WITA',
      sessionNote: 'Pengangkutan cepat sebelum depo ditutup malam',
    ),
    _DateOption(
      label: 'Besok',
      subLabel: '28 Sep 2026',
      sessionTitle: 'Pagi: 08:30 – 10:30 WITA',
      sessionNote: 'Cocok sebelum kepadatan aktivitas wantilan siang',
    ),
    _DateOption(
      label: 'Lusa',
      subLabel: '29 Sep 2026',
      sessionTitle: 'Pagi: 09:00 – 11:00 WITA',
      sessionNote: 'Jadwal reguler pasca upacara piodalan banjar',
    ),
  ];

  static const _mitraOptions = [
    _MitraOption(
      name: 'TPS3R Lestari Mandiri Ubud',
      rating: '4.9',
      pickupCount: '142x pickup di Ubud',
      distance: '1.8 km dari Balai Banjar Taman',
      driverName: 'I Ketut Sudirga',
      vehicleInfo: 'Isuzu Elf Bak Terpal • DK 8241 FE',
    ),
    _MitraOption(
      name: 'TPS3R Sayan Hijau Asri',
      rating: '4.8',
      pickupCount: '98x pickup di Ubud',
      distance: '2.4 km dari Balai Banjar Taman',
      driverName: 'I Made Suardana',
      vehicleInfo: 'Mitsubishi Colt Diesel • DK 8412 GB',
    ),
    _MitraOption(
      name: 'TPS3R Mas Bersih Mandiri',
      rating: '4.7',
      pickupCount: '76x pickup di Ubud',
      distance: '3.1 km dari Balai Banjar Taman',
      driverName: 'I Nyoman Artawan',
      vehicleInfo: 'Toyota Dyna Bak Terbuka • DK 8190 CD',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(
      text:
          'Akses masuk lewat gang samping wantilan, kunci gerbang depo dipegang pecalang jaga (Pak Wayan).',
    );
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  String _formatRupiah(int value) {
    final text = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final indexFromEnd = text.length - i;
      buffer.write(text[i]);
      if (indexFromEnd > 1 && indexFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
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

  void _showMitraPicker() {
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
                  'Pilih Mitra TPS3R',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                for (int i = 0; i < _mitraOptions.length; i++) ...[
                  _MitraChoiceTile(
                    mitra: _mitraOptions[i],
                    isSelected: i == _selectedMitraIndex,
                    onTap: () {
                      setState(() => _selectedMitraIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                  if (i != _mitraOptions.length - 1) const SizedBox(height: 8),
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
    final selectedFleet = _fleetOptions[_selectedFleetIndex];
    final selectedDate = _dateOptions[_selectedDateIndex];
    final selectedMitra = _mitraOptions[_selectedMitraIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const _PickupHeroBanner(),
        const SizedBox(height: 14),
        const _DepoLocationCard(),
        const SizedBox(height: 14),
        _FleetSelectionCard(
          options: _fleetOptions,
          selectedIndex: _selectedFleetIndex,
          formatRupiah: _formatRupiah,
          onSelect: (index) => setState(() => _selectedFleetIndex = index),
        ),
        const SizedBox(height: 14),
        _ScheduleCard(
          options: _dateOptions,
          selectedIndex: _selectedDateIndex,
          onSelect: (index) => setState(() => _selectedDateIndex = index),
        ),
        const SizedBox(height: 14),
        _MitraCard(
          mitra: selectedMitra,
          onCallTap: () =>
              _showMessage('Menghubungi ${selectedMitra.driverName}...'),
          onChangeMitraTap: _showMitraPicker,
        ),
        const SizedBox(height: 14),
        _DriverNotesCard(controller: _notesController),
        const SizedBox(height: 14),
        _CostSummaryCard(
          ritaseLabel: selectedFleet.ritaseLabel,
          totalFormatted: _formatRupiah(selectedFleet.price),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              if (widget.onProceedToPayment != null) {
                widget.onProceedToPayment!();
                return;
              }
              _showMessage(
                'Pesanan ${selectedFleet.ritaseLabel} (${selectedDate.label}) menuju pembayaran QRIS Desa.',
              );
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
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Lanjut ke Pembayaran QRIS Desa',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 19),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.verified_outlined,
              size: 14,
              color: SikaraColors.secondary,
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                'Pembayaran dapat dipotong dari Kas Sampah Banjar atau bayar via QRIS resmi.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 11,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _PickupHeroBanner extends StatelessWidget {
  const _PickupHeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: SikaraColors.primary.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: SikaraColors.badgeBright,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.local_shipping_outlined,
              color: SikaraColors.primary,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 7,
                        color: SikaraColors.badgeBright,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'PESAN RITASE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Penjemputan Sampah Upakara',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Pengangkutan limbah dari Balai Banjar menuju fasilitas komposter / TPS3R resmi.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 12,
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

class _DepoLocationCard extends StatelessWidget {
  const _DepoLocationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.warehouse_outlined,
                color: SikaraColors.primary,
                size: 19,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Lokasi Depo & Muatan',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.dangerSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 6.5, color: SikaraColors.danger),
                    SizedBox(width: 5),
                    Text(
                      '85% Penuh',
                      style: TextStyle(
                        color: SikaraColors.danger,
                        fontSize: 10.5,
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: SikaraColors.borderSubtle),
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: SikaraColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 11),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Depo Balai Banjar Taman',
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Jl. Sriwedari No. 12, Ubud, Gianyar',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11.5,
                        ),
                      ),
                      SizedBox(height: 5),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle_outline_rounded,
                                size: 13,
                                color: SikaraColors.secondary,
                              ),
                              SizedBox(width: 3),
                              Text(
                                'Akses Truk Lega',
                                style: TextStyle(
                                  color: SikaraColors.secondary,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '•  Zona Barat Wantilan',
                            style: TextStyle(
                              color: SikaraColors.mutedText,
                              fontSize: 10.5,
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
          const SizedBox(height: 11),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: SikaraColors.tertiary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        'Akumulasi Limbah Siap Angkut:',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '850',
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                    Text(
                      ' kg',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: const LinearProgressIndicator(
                    value: 0.85,
                    minHeight: 7,
                    backgroundColor: Color(0xFFD6E5D1),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      SikaraColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '± 17 Karung Jumbo Upakara',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 10.5,
                      ),
                    ),
                    Text(
                      '1 Ritase Penuh',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3F3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF6D4D4)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: SikaraColors.danger,
                  size: 19,
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        color: Color(0xFF7A2424),
                        fontSize: 11.5,
                        height: 1.4,
                      ),
                      children: [
                        TextSpan(
                          text: 'Kapasitas depo penampungan telah mencapai ',
                        ),
                        TextSpan(
                          text: '85%',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        TextSpan(
                          text: '. Sangat direkomendasikan penjemputan ',
                        ),
                        TextSpan(
                          text: 'hari ini atau besok',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        TextSpan(
                          text:
                              ' guna mencegah pembusukan terbuka saat piodalan.',
                        ),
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

class _FleetOption {
  final String title;
  final String capacity;
  final int price;
  final String unit;
  final String ritaseLabel;
  final bool recommended;

  const _FleetOption({
    required this.title,
    required this.capacity,
    required this.price,
    required this.unit,
    required this.ritaseLabel,
    required this.recommended,
  });
}

class _FleetSelectionCard extends StatelessWidget {
  final List<_FleetOption> options;
  final int selectedIndex;
  final String Function(int) formatRupiah;
  final ValueChanged<int> onSelect;

  const _FleetSelectionCard({
    required this.options,
    required this.selectedIndex,
    required this.formatRupiah,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                color: SikaraColors.primary,
                size: 19,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Pilih Kebutuhan Armada',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                'Tarif Standar\nPararem',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 10.5,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < options.length; i++) ...[
            _FleetOptionTile(
              option: options[i],
              isSelected: i == selectedIndex,
              priceFormatted: formatRupiah(options[i].price),
              onTap: () => onSelect(i),
            ),
            if (i != options.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  color: SikaraColors.secondary,
                  size: 17,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11,
                        height: 1.4,
                      ),
                      children: [
                        TextSpan(text: 'Tarif tetap sesuai kesepakatan '),
                        TextSpan(
                          text: 'Pararem Desa Adat & Forum TPS3R Gianyar:',
                          style: TextStyle(
                            color: SikaraColors.neutral,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' Rp 200.000 per ritase bersih tanpa biaya tak terduga.',
                        ),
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

class _FleetOptionTile extends StatelessWidget {
  final _FleetOption option;
  final bool isSelected;
  final String priceFormatted;
  final VoidCallback onTap;

  const _FleetOptionTile({
    required this.option,
    required this.isSelected,
    required this.priceFormatted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? const Color(0xFFE7F5DD) : SikaraColors.softSurface,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected
                  ? SikaraColors.secondary.withValues(alpha: 0.65)
                  : SikaraColors.borderSubtle,
              width: isSelected ? 1.4 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected
                      ? SikaraColors.primary
                      : const Color(0xFFDDE9D9),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  Icons.local_shipping_outlined,
                  color: isSelected ? Colors.white : SikaraColors.neutral,
                  size: 20,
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
                            option.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SikaraColors.neutral,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (option.recommended) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: SikaraColors.neutral,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'Rekomendasi',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      option.capacity,
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          priceFormatted,
                          style: const TextStyle(
                            color: SikaraColors.neutral,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          option.unit,
                          style: const TextStyle(
                            color: SikaraColors.mutedText,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? SikaraColors.primary
                      : const Color(0xFFDDE7DA),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 14,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateOption {
  final String label;
  final String subLabel;
  final String sessionTitle;
  final String sessionNote;

  const _DateOption({
    required this.label,
    required this.subLabel,
    required this.sessionTitle,
    required this.sessionNote,
  });
}

class _ScheduleCard extends StatelessWidget {
  final List<_DateOption> options;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _ScheduleCard({
    required this.options,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final selected = options[selectedIndex];
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                color: SikaraColors.primary,
                size: 18,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Jadwal Pengangkutan',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Icon(
                Icons.access_time_rounded,
                color: SikaraColors.mutedText,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 11),
          const Text(
            'Pilih Tanggal Pengambilan:',
            style: TextStyle(
              color: SikaraColors.mutedText,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(options.length, (index) {
              final opt = options[index];
              final isSelected = index == selectedIndex;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == options.length - 1 ? 0 : 8,
                  ),
                  child: Material(
                    color: isSelected
                        ? SikaraColors.primary
                        : SikaraColors.softSurface,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: () => onSelect(index),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected
                              ? null
                              : Border.all(color: SikaraColors.borderSubtle),
                        ),
                        child: Column(
                          children: [
                            Text(
                              opt.label,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : SikaraColors.neutral,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              opt.subLabel,
                              style: TextStyle(
                                color: isSelected
                                    ? SikaraColors.tertiary
                                    : SikaraColors.mutedText,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: SikaraColors.tertiary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.alarm_rounded,
                      size: 16,
                      color: SikaraColors.primary,
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Sesi Waktu Terpilih:',
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 12,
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
                        color: SikaraColors.badgeBright,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Terkonfirmasi',
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: SikaraColors.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selected.sessionTitle,
                              style: const TextStyle(
                                color: SikaraColors.neutral,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              selected.sessionNote,
                              style: const TextStyle(
                                color: SikaraColors.mutedText,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        color: SikaraColors.primary,
                        size: 20,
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
}

class _MitraOption {
  final String name;
  final String rating;
  final String pickupCount;
  final String distance;
  final String driverName;
  final String vehicleInfo;

  const _MitraOption({
    required this.name,
    required this.rating,
    required this.pickupCount,
    required this.distance,
    required this.driverName,
    required this.vehicleInfo,
  });
}

class _MitraCard extends StatelessWidget {
  final _MitraOption mitra;
  final VoidCallback onCallTap;
  final VoidCallback onChangeMitraTap;

  const _MitraCard({
    required this.mitra,
    required this.onCallTap,
    required this.onChangeMitraTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.handshake_outlined,
                color: SikaraColors.primary,
                size: 19,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Mitra TPS3R Penjemput',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Terverifikasi',
                  style: TextStyle(
                    color: SikaraColors.secondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: SikaraColors.tertiary,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: SikaraColors.primary,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.recycling_rounded,
                        color: Colors.white,
                        size: 24,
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
                                  mitra.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: SikaraColors.neutral,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.verified_rounded,
                                color: SikaraColors.secondary,
                                size: 15,
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Color(0xFFD97706),
                                size: 14,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                mitra.rating,
                                style: const TextStyle(
                                  color: SikaraColors.neutral,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '  •  ${mitra.pickupCount}',
                                style: const TextStyle(
                                  color: SikaraColors.mutedText,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(
                                Icons.near_me_outlined,
                                color: SikaraColors.secondary,
                                size: 13,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'Jarak armada: ${mitra.distance}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: SikaraColors.mutedText,
                                    fontSize: 11,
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
                const SizedBox(height: 11),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 17,
                        backgroundColor: SikaraColors.tertiary,
                        child: Icon(
                          Icons.person_outline_rounded,
                          color: SikaraColors.primary,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              mitra.driverName,
                              style: const TextStyle(
                                color: SikaraColors.neutral,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              mitra.vehicleInfo,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: SikaraColors.mutedText,
                                fontSize: 10.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: onCallTap,
                        style: IconButton.styleFrom(
                          backgroundColor: SikaraColors.tertiary,
                          foregroundColor: SikaraColors.primary,
                        ),
                        icon: const Icon(Icons.phone_outlined, size: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: FilledButton.icon(
                    onPressed: onChangeMitraTap,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFDCEBD6),
                      foregroundColor: SikaraColors.neutral,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                    icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                    label: const Text(
                      'Ganti Mitra Lain (Tersedia 3 Mitra)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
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

class _MitraChoiceTile extends StatelessWidget {
  final _MitraOption mitra;
  final bool isSelected;
  final VoidCallback onTap;

  const _MitraChoiceTile({
    required this.mitra,
    required this.isSelected,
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mitra.name,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${mitra.driverName} • ${mitra.distance}',
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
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

class _DriverNotesCard extends StatelessWidget {
  final TextEditingController controller;

  const _DriverNotesCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.notes_rounded,
                color: SikaraColors.primary,
                size: 19,
              ),
              SizedBox(width: 8),
              Text(
                'Catatan Khusus Pengemudi',
                style: TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          TextField(
            controller: controller,
            maxLines: 3,
            style: const TextStyle(
              color: SikaraColors.neutral,
              fontSize: 12.5,
              height: 1.4,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: SikaraColors.softSurface,
              contentPadding: const EdgeInsets.all(12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: SikaraColors.borderSubtle),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: SikaraColors.secondary,
                  width: 1.3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 9),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: SikaraColors.mutedText,
                size: 15,
              ),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Sopir akan mengonfirmasi via WhatsApp 15 menit sebelum kedatangan.',
                  style: TextStyle(
                    color: SikaraColors.mutedText,
                    fontSize: 11,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CostSummaryCard extends StatelessWidget {
  final String ritaseLabel;
  final String totalFormatted;

  const _CostSummaryCard({
    required this.ritaseLabel,
    required this.totalFormatted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _pickupCardDecoration(),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                color: SikaraColors.primary,
                size: 19,
              ),
              SizedBox(width: 8),
              Text(
                'Rincian & Subsidi Adat',
                style: TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Jasa Angkut ($ritaseLabel)',
                style: const TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 12.5,
                ),
              ),
              Text(
                totalFormatted,
                style: const TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Pengolahan Kompos Terpadu',
                  style: TextStyle(
                    color: SikaraColors.mutedText,
                    fontSize: 12.5,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.pillHighlight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.eco_outlined,
                      size: 12,
                      color: SikaraColors.primary,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Subsidi Kas Adat',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Biaya Pengawasan & Doket TPS3R',
                style: TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 12.5,
                ),
              ),
              Text(
                'Gratis',
                style: TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: SikaraColors.borderSubtle),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Kewajiban Pembayaran:',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      totalFormatted,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: SikaraColors.borderSubtle),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.qr_code_2_rounded,
                      size: 14,
                      color: SikaraColors.primary,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Kas Banjar / QRIS',
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

BoxDecoration _pickupCardDecoration() {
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
