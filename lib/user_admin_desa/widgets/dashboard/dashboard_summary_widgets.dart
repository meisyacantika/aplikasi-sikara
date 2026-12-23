import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';

class GreetingDepoCard extends StatelessWidget {
  const GreetingDepoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: sikaraCardDecoration(),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: SikaraColors.tertiary,
                    child: Icon(
                      Icons.person_rounded,
                      color: SikaraColors.primary,
                      size: 28,
                    ),
                  ),
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: SikaraColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRAJURU BANJAR TAMAN',
                      style: TextStyle(
                        color: SikaraColors.secondary,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Om Swastyastu, Jero Mangku',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Senin, 14 April 2025 • Wraspati Umanis',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SikaraColors.mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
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
                      Icons.circle,
                      size: 7,
                      color: SikaraColors.secondary,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Aktif',
                      style: TextStyle(
                        color: SikaraColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: SikaraColors.softSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: SikaraColors.borderSubtle),
                  ),
                  child: const Icon(
                    Icons.warehouse_outlined,
                    color: SikaraColors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Depo Upakara Buka (07:00 - 18:00)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Kapasitas Bak Terisi: 78%',
                        style: TextStyle(
                          color: SikaraColors.mutedText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 58,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.78,
                      minHeight: 7,
                      backgroundColor: Color(0xFFD8E6D3),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        SikaraColors.primary,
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

class UrgentBannerCard extends StatelessWidget {
  final VoidCallback onOrderPickup;

  const UrgentBannerCard({
    super.key,required this.onOrderPickup});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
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
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: SikaraColors.primary.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -18,
            child: Icon(
              Icons.eco_rounded,
              size: 110,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.campaign_outlined,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: SikaraColors.badgeBright,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'Penting',
                                  style: TextStyle(
                                    color: SikaraColors.neutral,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const Text(
                                'H-3 Hari Raya Saraswati',
                                style: TextStyle(
                                  color: SikaraColors.tertiary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text.rich(
                            TextSpan(
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Estimasi timbunan canang, danyuh, & banten melonjak ',
                                ),
                                TextSpan(
                                  text: '3x lipat',
                                  style: TextStyle(fontWeight: FontWeight.w800),
                                ),
                                TextSpan(
                                  text: ' di seluruh pekarangan krama.',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: onOrderPickup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: SikaraColors.neutral,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Pesan Armada Pickup Tambahan',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 18),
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

class MetricsGrid extends StatelessWidget {
  final String monthlyWeightFormatted;

  const MetricsGrid({
    super.key,
    this.monthlyWeightFormatted = '3.420',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                icon: Icons.compost_rounded,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: '↗ +14%',
                badgeBg: SikaraColors.tertiary,
                badgeColor: SikaraColors.secondary,
                mainValue: monthlyWeightFormatted,
                unitText: ' kg',
                subtitle: 'Upakara Bulan Ini',
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: _MetricCard(
                icon: Icons.groups_rounded,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: '87% KK',
                badgeBg: Colors.transparent,
                badgeColor: SikaraColors.secondary,
                mainValue: '184',
                unitText: ' / 210 KK',
                subtitle: 'Krama Aktif Menyetor',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: _MetricCard(
                icon: Icons.restore_from_trash_outlined,
                iconBg: SikaraColors.dangerSoft,
                iconColor: SikaraColors.danger,
                badgeText: 'Penuh',
                badgeBg: SikaraColors.dangerSoft,
                badgeColor: SikaraColors.danger,
                mainValue: '780',
                unitText: ' / 1k kg',
                subtitle: 'Perlu Jemput Segera',
                subtitleColor: SikaraColors.danger,
                subtitleBold: true,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _MetricCard(
                icon: Icons.payments_outlined,
                iconBg: SikaraColors.tertiary,
                iconColor: SikaraColors.primary,
                badgeText: 'Kas Banjar',
                badgeBg: Colors.transparent,
                badgeColor: SikaraColors.secondary,
                mainValue: 'Rp 1,45M',
                mainValueColor: SikaraColors.secondary,
                unitText: '',
                subtitle: 'Operasional Mandiri',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String badgeText;
  final Color badgeBg;
  final Color badgeColor;
  final String mainValue;
  final Color mainValueColor;
  final String unitText;
  final String subtitle;
  final Color subtitleColor;
  final bool subtitleBold;

  const _MetricCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.badgeText,
    required this.badgeBg,
    required this.badgeColor,
    required this.mainValue,
    this.mainValueColor = SikaraColors.neutral,
    required this.unitText,
    required this.subtitle,
    this.subtitleColor = SikaraColors.mutedText,
    this.subtitleBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: sikaraCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 19),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: badgeBg == Colors.transparent ? 0 : 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  mainValue,
                  style: TextStyle(
                    color: mainValueColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                if (unitText.isNotEmpty)
                  Text(
                    unitText,
                    style: const TextStyle(
                      color: SikaraColors.mutedText,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: subtitleColor,
              fontSize: 11.5,
              fontWeight: subtitleBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class PalemahanQuoteCard extends StatelessWidget {
  const PalemahanQuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SikaraColors.tertiary,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD9EBD2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: SikaraColors.pillHighlight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.self_improvement_rounded,
              color: SikaraColors.primary,
              size: 23,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PALEMAHAN BANJAR TAMAN',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '“Ngewentenang desa asri, nglaksanayang Tri Hita Karana saking luu upakara dados amreta.”',
                  style: TextStyle(
                    color: Color(0xFF364939),
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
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
