import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';

class WeightInputCard extends StatelessWidget {
  final String weightText;
  final VoidCallback onTareTap;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final ValueChanged<double> onQuickAdd;

  const WeightInputCard({
    super.key,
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
      decoration: sikaraCardDecoration(),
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

class QualityChecklistCard extends StatelessWidget {
  final bool freePlastic;
  final bool incenseExtinguished;
  final ValueChanged<bool> onTogglePlastic;
  final ValueChanged<bool> onToggleIncense;

  const QualityChecklistCard({
    super.key,
    required this.freePlastic,
    required this.incenseExtinguished,
    required this.onTogglePlastic,
    required this.onToggleIncense,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: sikaraCardDecoration(),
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

class LivePointSummaryCard extends StatelessWidget {
  final String weightText;
  final String rateLabel;
  final int basePoints;
  final int bonusPoints;
  final int totalPoints;
  final String newBalanceText;
  final String voucherText;

  const LivePointSummaryCard({
    super.key,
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
