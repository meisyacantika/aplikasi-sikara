import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';
import '../../models/admin_models.dart';

class PosHeaderCard extends StatelessWidget {
  const PosHeaderCard({super.key});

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

class SectionHeader extends StatelessWidget {
  final String step;
  final String title;
  final Widget trailing;

  const SectionHeader({
    super.key,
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

class SearchKramaBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onScanTap;

  const SearchKramaBar({
    super.key,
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

class SelectedKramaCard extends StatelessWidget {
  final KramaData krama;
  final String pointsFormatted;
  final VoidCallback onChangeTap;

  const SelectedKramaCard({
    super.key,
    required this.krama,
    required this.pointsFormatted,
    required this.onChangeTap,
  });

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

class KramaChoiceTile extends StatelessWidget {
  final KramaData krama;
  final bool isSelected;
  final String pointsFormatted;
  final VoidCallback onTap;

  const KramaChoiceTile({
    super.key,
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

class CategoryGrid extends StatelessWidget {
  final List<WasteCategory> categories;
  final Set<int> selectedIndices;
  final ValueChanged<int> onToggle;

  const CategoryGrid({
    super.key,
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
  final WasteCategory category;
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
