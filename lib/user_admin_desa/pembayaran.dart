import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/widgets/sikara_ui.dart';
import 'widgets/pembayaran/pembayaran_detail_widgets.dart';
import 'widgets/pembayaran/pembayaran_header_widgets.dart';

/// Halaman pembayaran QRIS Desa & Kas Banjar untuk penjemputan upakara.
/// Ditampilkan di dalam [DashboardAdminPage] pada tab Kas.
class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  static const String _orderNumber = '#PKP-20260927-003';

  int _selectedSourceIndex = 0; // 0 = QRIS Dinamis, 1 = Debit Kas Giro
  int _remainingSeconds = 14 * 60 + 49;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remainingSeconds <= 0) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingSeconds--;
      });
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  String get _formattedTimer {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _showMessage(String message) => showSikaraSnackBar(context, message);

  Future<void> _copyOrderNumber() async {
    await Clipboard.setData(const ClipboardData(text: _orderNumber));
    if (!mounted) return;
    _showMessage('Nomor pesanan $_orderNumber disalin.');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        StatusOrderCard(
          orderNumber: _orderNumber,
          timerText: _formattedTimer,
          onCopyTap: _copyOrderNumber,
        ),
        const SizedBox(height: 14),
        QrisCard(
          onSaveTap: () =>
              _showMessage('Kode QRIS disimpan ke galeri perangkat.'),
          onShareTap: () =>
              _showMessage('Mengirim kode QRIS ke kasir/bendahara...'),
        ),
        const SizedBox(height: 14),
        const TotalBillBanner(),
        const SizedBox(height: 14),
        const CostBreakdownCard(),
        const SizedBox(height: 14),
        FundingSourceCard(
          selectedIndex: _selectedSourceIndex,
          onSelect: (index) => setState(() => _selectedSourceIndex = index),
        ),
        const SizedBox(height: 14),
        VerificationCard(
          onCheckStatusTap: () => _showMessage(
            _selectedSourceIndex == 0
                ? 'Memeriksa status QRIS untuk $_orderNumber...'
                : 'Memverifikasi debit Kas Giro BPD Bali...',
          ),
          onUploadProofTap: () =>
              _showMessage('Membuka unggah bukti transfer manual...'),
        ),
        const SizedBox(height: 14),
        const EcoImpactBanner(),
        const SizedBox(height: 12),
        const SecurityNoteFooter(),
        const SizedBox(height: 8),
      ],
    );
  }
}
