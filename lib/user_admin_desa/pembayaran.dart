import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dashboard_admin.dart';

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
        _StatusOrderCard(
          orderNumber: _orderNumber,
          timerText: _formattedTimer,
          onCopyTap: _copyOrderNumber,
        ),
        const SizedBox(height: 14),
        _QrisCard(
          onSaveTap: () => _showMessage('Kode QRIS disimpan ke galeri perangkat.'),
          onShareTap: () => _showMessage('Mengirim kode QRIS ke kasir/bendahara...'),
        ),
        const SizedBox(height: 14),
        const _TotalBillBanner(),
        const SizedBox(height: 14),
        const _CostBreakdownCard(),
        const SizedBox(height: 14),
        _FundingSourceCard(
          selectedIndex: _selectedSourceIndex,
          onSelect: (index) => setState(() => _selectedSourceIndex = index),
        ),
        const SizedBox(height: 14),
        _VerificationCard(
          onCheckStatusTap: () => _showMessage(
            _selectedSourceIndex == 0
                ? 'Memeriksa status QRIS untuk $_orderNumber...'
                : 'Memverifikasi debit Kas Giro BPD Bali...',
          ),
          onUploadProofTap: () =>
              _showMessage('Membuka unggah bukti transfer manual...'),
        ),
        const SizedBox(height: 14),
        const _EcoImpactBanner(),
        const SizedBox(height: 12),
        const _SecurityNoteFooter(),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _StatusOrderCard extends StatelessWidget {
  final String orderNumber;
  final String timerText;
  final VoidCallback onCopyTap;

  const _StatusOrderCard({
    required this.orderNumber,
    required this.timerText,
    required this.onCopyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _paymentCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.dangerSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 7, color: SikaraColors.danger),
                    SizedBox(width: 6),
                    Text(
                      'Menunggu Pembayaran',
                      style: TextStyle(
                        color: SikaraColors.danger,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.timer_outlined,
                size: 15,
                color: SikaraColors.neutral,
              ),
              const SizedBox(width: 4),
              Text(
                timerText,
                style: const TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'NO. PESANAN PENJEMPUTAN',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            orderNumber,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SikaraColors.neutral,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: onCopyTap,
                          borderRadius: BorderRadius.circular(6),
                          child: const Padding(
                            padding: EdgeInsets.all(2),
                            child: Icon(
                              Icons.copy_rounded,
                              size: 16,
                              color: SikaraColors.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Banjar Asal',
                    style: TextStyle(
                      color: SikaraColors.mutedText,
                      fontSize: 10.5,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Taman, Ubud',
                    style: TextStyle(
                      color: SikaraColors.neutral,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QrisCard extends StatelessWidget {
  final VoidCallback onSaveTap;
  final VoidCallback onShareTap;

  const _QrisCard({
    required this.onSaveTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _paymentCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'QRIS',
                style: TextStyle(
                  color: Color(0xFFB91C1C),
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Quick Response Code\nIndonesian Standard',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 8.5,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      size: 12,
                      color: SikaraColors.primary,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'NMID TERVERIFIKASI',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: SikaraColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.local_shipping_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 11),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TPS3R Lestari Mandiri Ubud',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'NMID: ID102003928192 • DLH Gianyar',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: SikaraColors.borderSubtle),
              boxShadow: [
                BoxShadow(
                  color: SikaraColors.primary.withValues(alpha: 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(
                  width: 186,
                  height: 186,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(186, 186),
                        painter: _QrisPatternPainter(),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: SikaraColors.pillHighlight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.eco_rounded,
                            color: SikaraColors.primary,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: SikaraColors.softSurface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'SIKARA-QR-AUTO-LOCK',
                    style: TextStyle(
                      color: SikaraColors.mutedText,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text.rich(
              TextSpan(
                style: TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 11.5,
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: 'Pindai dengan '),
                  TextSpan(
                    text: 'M-Banking',
                    style: TextStyle(
                      color: SikaraColors.neutral,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(text: ' (BPD Bali, BCA, Mandiri, BRI) atau '),
                  TextSpan(
                    text: 'e-Wallet',
                    style: TextStyle(
                      color: SikaraColors.neutral,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(text: ' (GoPay, OVO, Dana).'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: OutlinedButton.icon(
                    onPressed: onSaveTap,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: SikaraColors.softSurface,
                      foregroundColor: SikaraColors.neutral,
                      side: const BorderSide(color: SikaraColors.borderSubtle),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.download_rounded, size: 17),
                    label: const Text(
                      'Simpan QR',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: FilledButton.icon(
                    onPressed: onShareTap,
                    style: FilledButton.styleFrom(
                      backgroundColor: SikaraColors.pillHighlight,
                      foregroundColor: SikaraColors.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.share_outlined, size: 17),
                    label: const Text(
                      'Kirim ke Kasir',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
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
}

class _QrisPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const grid = 21;
    final cell = size.width / grid;
    final paint = Paint()..color = SikaraColors.primary;

    void drawFinder(int col, int row) {
      final outer = RRect.fromRectAndRadius(
        Rect.fromLTWH(col * cell, row * cell, cell * 7, cell * 7),
        Radius.circular(cell * 0.9),
      );
      canvas.drawRRect(outer, paint);

      final middle = RRect.fromRectAndRadius(
        Rect.fromLTWH((col + 1) * cell, (row + 1) * cell, cell * 5, cell * 5),
        Radius.circular(cell * 0.5),
      );
      canvas.drawRRect(middle, Paint()..color = Colors.white);

      final inner = RRect.fromRectAndRadius(
        Rect.fromLTWH((col + 2) * cell, (row + 2) * cell, cell * 3, cell * 3),
        Radius.circular(cell * 0.4),
      );
      canvas.drawRRect(inner, paint);
    }

    drawFinder(0, 0);
    drawFinder(grid - 7, 0);
    drawFinder(0, grid - 7);

    // Pola modul dekoratif deterministik agar terlihat seperti QR rapi.
    for (int r = 0; r < grid; r++) {
      for (int c = 0; c < grid; c++) {
        final inTopLeft = r < 8 && c < 8;
        final inTopRight = r < 8 && c >= grid - 8;
        final inBottomLeft = r >= grid - 8 && c < 8;
        final inCenterLogo = r >= 8 && r <= 12 && c >= 8 && c <= 12;
        if (inTopLeft || inTopRight || inBottomLeft || inCenterLogo) {
          continue;
        }
        final hash = (r * 31 + c * 17 + r * c) % 5;
        if (hash == 0 || hash == 2) {
          final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(
              c * cell + cell * 0.1,
              r * cell + cell * 0.1,
              cell * 0.8,
              cell * 0.8,
            ),
            Radius.circular(cell * 0.25),
          );
          canvas.drawRRect(rect, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TotalBillBanner extends StatelessWidget {
  const _TotalBillBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: SikaraColors.primary,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: SikaraColors.primary.withValues(alpha: 0.2),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TOTAL TAGIHAN RITUAL',
                  style: TextStyle(
                    color: SikaraColors.pillHighlight,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Rp 200.000',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '1 Ritase Limbah Banten & Canang (850 kg)',
                  style: TextStyle(
                    color: SikaraColors.tertiary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.payments_outlined,
              color: Colors.white,
              size: 23,
            ),
          ),
        ],
      ),
    );
  }
}

class _CostBreakdownCard extends StatelessWidget {
  const _CostBreakdownCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _paymentCardDecoration(),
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
              Expanded(
                child: Text(
                  'Rincian Biaya Pengangkutan',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '4 Pos\nItem',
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
          const SizedBox(height: 14),
          const _BreakdownRow(
            label: 'Ritase Armada Truk Banjar (1 Trip)',
            trailing: Text(
              'Rp 200.000',
              style: TextStyle(
                color: SikaraColors.neutral,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _BreakdownRow(
            label: 'Biaya Platform SIKARA',
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: SikaraColors.pillHighlight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Rp 0 (Subsidi Desa)',
                style: TextStyle(
                  color: SikaraColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const _BreakdownRow(
            label: 'Insentif Pilah Upakara Mandiri',
            trailing: Text(
              '- Rp 0',
              style: TextStyle(
                color: SikaraColors.secondary,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total yang Harus Dibayar',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Rp 200.000',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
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

class _BreakdownRow extends StatelessWidget {
  final String label;
  final Widget trailing;

  const _BreakdownRow({
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.circle, size: 5.5, color: SikaraColors.secondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: SikaraColors.mutedText,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 8),
        trailing,
      ],
    );
  }
}

class _FundingSourceCard extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _FundingSourceCard({
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _paymentCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilihan Sumber Dana Banjar',
            style: TextStyle(
              color: SikaraColors.neutral,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _FundingOptionTile(
            title: 'QRIS Dinamis Desa',
            badgeText: 'Otomatis',
            badgeBg: SikaraColors.badgeBright,
            badgeColor: SikaraColors.neutral,
            subtitle:
                'Pemindaian langsung oleh bendahara atau prajuru piket banjar.',
            isSelected: selectedIndex == 0,
            onTap: () => onSelect(0),
          ),
          const SizedBox(height: 10),
          _FundingOptionTile(
            title: 'Debit Kas Giro BPD Bali',
            badgeText: 'ADAT - UBD',
            badgeBg: SikaraColors.tertiary,
            badgeColor: SikaraColors.mutedText,
            subtitle:
                'Potong langsung saldo kas desa (Sisa: Rp 1.450.000).',
            isSelected: selectedIndex == 1,
            onTap: () => onSelect(1),
          ),
        ],
      ),
    );
  }
}

class _FundingOptionTile extends StatelessWidget {
  final String title;
  final String badgeText;
  final Color badgeBg;
  final Color badgeColor;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _FundingOptionTile({
    required this.title,
    required this.badgeText,
    required this.badgeBg,
    required this.badgeColor,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? SikaraColors.softSurface : Colors.white,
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
                  ? SikaraColors.secondary.withValues(alpha: 0.65)
                  : SikaraColors.borderSubtle,
              width: isSelected ? 1.3 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 20,
                  color: isSelected
                      ? SikaraColors.primary
                      : SikaraColors.mutedText,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SikaraColors.neutral,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            badgeText,
                            style: TextStyle(
                              color: badgeColor,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VerificationCard extends StatelessWidget {
  final VoidCallback onCheckStatusTap;
  final VoidCallback onUploadProofTap;

  const _VerificationCard({
    required this.onCheckStatusTap,
    required this.onUploadProofTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SikaraColors.tertiary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD7E8D0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: SikaraColors.pillHighlight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.autorenew_rounded,
                  color: SikaraColors.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pengecekan Otomatis Aktif',
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'Laman akan terupdate saat dana diterima TPS3R.',
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 46,
            child: ElevatedButton.icon(
              onPressed: onCheckStatusTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: SikaraColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 19),
              label: const Text(
                'Cek Status Pembayaran Manual',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 42,
            child: OutlinedButton.icon(
              onPressed: onUploadProofTap,
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.7),
                foregroundColor: SikaraColors.neutral,
                side: const BorderSide(color: SikaraColors.borderSubtle),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              icon: const Icon(Icons.upload_file_outlined, size: 17),
              label: const Text(
                'Konfirmasi Bukti Transfer Manual',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EcoImpactBanner extends StatelessWidget {
  const _EcoImpactBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 92,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1F3E12),
              SikaraColors.primary,
              SikaraColors.secondary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              right: -12,
              top: -16,
              child: Icon(
                Icons.local_florist_rounded,
                size: 98,
                color: SikaraColors.badgeBright.withValues(alpha: 0.16),
              ),
            ),
            Positioned(
              left: 20,
              top: -12,
              child: Icon(
                Icons.eco_rounded,
                size: 64,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    SikaraColors.neutral.withValues(alpha: 0.62),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: Row(
                children: [
                  Icon(
                    Icons.compost_rounded,
                    color: SikaraColors.badgeBright,
                    size: 16,
                  ),
                  SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      '100% Upakara diproses jadi pupuk organik kompos Banjar.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SecurityNoteFooter extends StatelessWidget {
  const _SecurityNoteFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: SikaraColors.tertiary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD9EBD2)),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: SikaraColors.primary,
            size: 17,
          ),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'Terenkripsi Standar Bank Indonesia & LPDUK Desa Adat Ubud.',
              style: TextStyle(
                color: SikaraColors.mutedText,
                fontSize: 11,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _paymentCardDecoration() {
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
