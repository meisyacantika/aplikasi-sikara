import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';
import '../../data/admin_mock_data.dart';
import '../../models/admin_models.dart';

class OngoingPickupCard extends StatelessWidget {
  final VoidCallback onTrackTap;

  const OngoingPickupCard({
    super.key,required this.onTrackTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: sikaraCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  'PENJEMPUTAN BERLANGSUNG',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Truk Reguler',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFD9EED1), Color(0xFFBEDFB2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.local_shipping_rounded,
                    color: SikaraColors.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TPS3R Lestari Mandiri',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Truk Engkel • DK 8241 FE (Pak Wayan)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 13,
                            color: SikaraColors.neutral,
                          ),
                          SizedBox(width: 4),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '14:15 WITA ',
                                    style: TextStyle(
                                      color: SikaraColors.neutral,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '(~18 menit lagi)',
                                    style: TextStyle(
                                      color: SikaraColors.mutedText,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              overflow: TextOverflow.ellipsis,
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
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: 108,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(painter: _MapPreviewPainter()),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          SikaraColors.neutral.withValues(alpha: 0.72),
                        ],
                        stops: const [0.38, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 10,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.navigation_rounded,
                          color: SikaraColors.badgeBright,
                          size: 15,
                        ),
                        const SizedBox(width: 6),
                        const Expanded(
                          child: Text(
                            'Driver melintas Jl. Raya Suweta',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '1.8 km',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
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
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: FilledButton.icon(
              onPressed: onTrackTap,
              style: FilledButton.styleFrom(
                backgroundColor: SikaraColors.tertiary,
                foregroundColor: SikaraColors.neutral,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.map_outlined, size: 18),
              label: const Text(
                'Lacak Posisi Truk & Konfirmasi Bak',
                style: TextStyle(
                  fontSize: 12.5,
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

class _MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFE7EFE5);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final minorRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.28),
      Offset(size.width * 0.65, size.height * 0.85),
      minorRoad,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, 0),
      Offset(size.width * 0.42, size.height),
      minorRoad,
    );

    final routePath = Path()
      ..moveTo(size.width * 0.08, size.height * 0.65)
      ..quadraticBezierTo(
        size.width * 0.38,
        size.height * 0.12,
        size.width * 0.78,
        size.height * 0.48,
      );
    canvas.drawPath(routePath, roadPaint);

    final activeRoute = Paint()
      ..color = SikaraColors.secondary
      ..strokeWidth = 3.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(routePath, activeRoute);

    // Titik awal (truk) & tujuan (depo).
    final haloPaint = Paint()
      ..color = SikaraColors.secondary.withValues(alpha: 0.22);
    final truckDot = Offset(size.width * 0.28, size.height * 0.44);
    canvas.drawCircle(truckDot, 13, haloPaint);
    canvas.drawCircle(truckDot, 6, Paint()..color = SikaraColors.secondary);
    canvas.drawCircle(truckDot, 2.5, Paint()..color = Colors.white);

    final depoDot = Offset(size.width * 0.78, size.height * 0.48);
    canvas.drawCircle(depoDot, 10, Paint()..color = SikaraColors.primary.withValues(alpha: 0.2));
    canvas.drawCircle(depoDot, 5.5, Paint()..color = SikaraColors.primary);
    canvas.drawCircle(depoDot, 2.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class QuickActionsSection extends StatelessWidget {
  final ValueChanged<String> onActionTap;
  final VoidCallback onCatatTap;
  final VoidCallback onPickupTap;

  const QuickActionsSection({
    super.key,
    required this.onActionTap,
    required this.onCatatTap,
    required this.onPickupTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Aksi Cepat Prajuru',
              style: TextStyle(
                color: SikaraColors.neutral,
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'Layanan Harian',
              style: TextStyle(
                color: SikaraColors.mutedText,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.hourglass_bottom_rounded,
                title: 'Timbang Upakara',
                subtitle: 'Catat setoran krama',
                isFeatured: true,
                onTap: onCatatTap,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.local_shipping_outlined,
                title: 'Pesan Pickup',
                subtitle: 'Armada TPS3R Ubud',
                onTap: onPickupTap,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.stars_outlined,
                title: 'Verifikasi Poin',
                subtitle: 'Kupon sembako krama',
                onTap: () => onActionTap('Membuka daftar Verifikasi Poin...'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.assignment_outlined,
                title: 'Laporan Desa',
                subtitle: 'Ekspor data bulanan',
                onTap: () => onActionTap('Menyiapkan ekspor Laporan Desa...'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isFeatured;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isFeatured = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isFeatured ? SikaraColors.primary : SikaraColors.cardSurface;
    final titleColor = isFeatured ? Colors.white : SikaraColors.neutral;
    final subtitleColor =
        isFeatured ? SikaraColors.tertiary : SikaraColors.mutedText;
    final iconBg = isFeatured
        ? Colors.white.withValues(alpha: 0.16)
        : SikaraColors.tertiary;
    final iconColor = isFeatured ? Colors.white : SikaraColors.primary;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: isFeatured
                ? null
                : Border.all(color: SikaraColors.borderSubtle),
            boxShadow: [
              BoxShadow(
                color: SikaraColors.primary.withValues(alpha: isFeatured ? 0.18 : 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: subtitleColor,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecentDepositsCard extends StatelessWidget {
  final List<DepositItem>? deposits;
  final VoidCallback onSeeAllTap;

  const RecentDepositsCard({
    super.key,
    this.deposits,
    required this.onSeeAllTap,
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
              const Icon(
                Icons.history_rounded,
                color: SikaraColors.neutral,
                size: 20,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Setoran Terkini di Balai',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: onSeeAllTap,
                style: TextButton.styleFrom(
                  foregroundColor: SikaraColors.secondary,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (int i = 0;
              i < (deposits ?? adminRecentDeposits).length;
              i++) ...[
            _DepositTile(item: (deposits ?? adminRecentDeposits)[i]),
            if (i != (deposits ?? adminRecentDeposits).length - 1)
              const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _DepositTile extends StatelessWidget {
  final DepositItem item;

  const _DepositTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: SikaraColors.softSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: item.avatarBg,
            child: Text(
              item.initials,
              style: const TextStyle(
                color: SikaraColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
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
                        item.name,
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
                    Text(
                      item.timeAgo,
                      style: TextStyle(
                        color: item.isRecent
                            ? SikaraColors.secondary
                            : SikaraColors.mutedText,
                        fontSize: 10.5,
                        fontWeight: item.isRecent
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SikaraColors.mutedText,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 7,
                  runSpacing: 5,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: SikaraColors.borderSubtle),
                      ),
                      child: Text(
                        item.weight,
                        style: const TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 10.5,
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
                        color: SikaraColors.pillHighlight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.autorenew_rounded,
                            size: 11,
                            color: SikaraColors.primary,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            item.points,
                            style: const TextStyle(
                              color: SikaraColors.primary,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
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
