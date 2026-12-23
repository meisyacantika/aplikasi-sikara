import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';
import '../../models/admin_models.dart';

class PickupHeroBanner extends StatelessWidget {
  const PickupHeroBanner({super.key});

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

class DepoLocationCard extends StatelessWidget {
  const DepoLocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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

class FleetSelectionCard extends StatelessWidget {
  final List<FleetOption> options;
  final int selectedIndex;
  final String Function(int) formatRupiah;
  final ValueChanged<int> onSelect;

  const FleetSelectionCard({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.formatRupiah,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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
            FleetOptionTile(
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

class FleetOptionTile extends StatelessWidget {
  final FleetOption option;
  final bool isSelected;
  final String priceFormatted;
  final VoidCallback onTap;

  const FleetOptionTile({
    super.key,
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

class ScheduleCard extends StatelessWidget {
  final List<DateOption> options;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const ScheduleCard({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final selected = options[selectedIndex];
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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
