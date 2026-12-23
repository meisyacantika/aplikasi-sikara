import 'package:flutter/material.dart';

import '../core/theme/sikara_colors.dart';
import '../core/utils/formatters.dart';
import '../core/widgets/sikara_ui.dart';
import 'data/admin_mock_data.dart';
import 'state/admin_state.dart';
import 'widgets/pickup/pickup_details_widgets.dart';
import 'widgets/pickup/pickup_selection_widgets.dart';

/// Halaman daftar & pemesanan penjemputan (Pickup) oleh Admin Desa.
/// Dapat ditampilkan langsung di dalam [DashboardAdminPage] pada tab Pickup.
class PickupPage extends StatefulWidget {
  final AdminSessionState? adminState;
  final VoidCallback? onProceedToPayment;

  const PickupPage({
    super.key,
    this.adminState,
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

  void _showMessage(String message) => showSikaraSnackBar(context, message);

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
                const SikaraSheetHandle(),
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
                for (int i = 0; i < adminMitraOptions.length; i++) ...[
                  MitraChoiceTile(
                    mitra: adminMitraOptions[i],
                    isSelected: i == _selectedMitraIndex,
                    onTap: () {
                      setState(() => _selectedMitraIndex = i);
                      Navigator.pop(context);
                    },
                  ),
                  if (i != adminMitraOptions.length - 1)
                    const SizedBox(height: 8),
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
    final selectedFleet = adminFleetOptions[_selectedFleetIndex];
    final selectedDate = adminDateOptions[_selectedDateIndex];
    final selectedMitra = adminMitraOptions[_selectedMitraIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const PickupHeroBanner(),
        const SizedBox(height: 14),
        const DepoLocationCard(),
        const SizedBox(height: 14),
        FleetSelectionCard(
          options: adminFleetOptions,
          selectedIndex: _selectedFleetIndex,
          formatRupiah: formatRupiah,
          onSelect: (index) => setState(() => _selectedFleetIndex = index),
        ),
        const SizedBox(height: 14),
        ScheduleCard(
          options: adminDateOptions,
          selectedIndex: _selectedDateIndex,
          onSelect: (index) => setState(() => _selectedDateIndex = index),
        ),
        const SizedBox(height: 14),
        MitraCard(
          mitra: selectedMitra,
          onCallTap: () =>
              _showMessage('Menghubungi ${selectedMitra.driverName}...'),
          onChangeMitraTap: _showMitraPicker,
        ),
        const SizedBox(height: 14),
        DriverNotesCard(controller: _notesController),
        const SizedBox(height: 14),
        CostSummaryCard(
          ritaseLabel: selectedFleet.ritaseLabel,
          totalFormatted: formatRupiah(selectedFleet.price),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              widget.adminState?.updatePickupOrder(
                fleet: selectedFleet,
                date: selectedDate,
                mitra: selectedMitra,
              );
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
