import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';

class StatusOrderCard extends StatelessWidget {
  final String orderNumber;
  final String timerText;
  final bool isVerified;
  final VoidCallback onCopyTap;

  const StatusOrderCard({
    super.key,
    required this.orderNumber,
    required this.timerText,
    this.isVerified = false,
    required this.onCopyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: sikaraCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isVerified
                      ? SikaraColors.pillHighlight
                      : SikaraColors.dangerSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isVerified ? Icons.check_circle : Icons.circle,
                      size: isVerified ? 12 : 7,
                      color: isVerified
                          ? SikaraColors.primary
                          : SikaraColors.danger,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isVerified
                          ? 'Pembayaran Terverifikasi'
                          : 'Menunggu Pembayaran',
                      style: TextStyle(
                        color: isVerified
                            ? SikaraColors.primary
                            : SikaraColors.danger,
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

class QrisCard extends StatelessWidget {
  final String mitraName;
  final VoidCallback onSaveTap;
  final VoidCallback onShareTap;

  const QrisCard({
    super.key,
    this.mitraName = 'TPS3R Lestari Mandiri Ubud',
    required this.onSaveTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mitraName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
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
