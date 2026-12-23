import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';
import '../../models/admin_models.dart';

class MitraCard extends StatelessWidget {
  final MitraOption mitra;
  final VoidCallback onCallTap;
  final VoidCallback onChangeMitraTap;

  const MitraCard({
    super.key,
    required this.mitra,
    required this.onCallTap,
    required this.onChangeMitraTap,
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

class MitraChoiceTile extends StatelessWidget {
  final MitraOption mitra;
  final bool isSelected;
  final VoidCallback onTap;

  const MitraChoiceTile({
    super.key,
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

class DriverNotesCard extends StatelessWidget {
  final TextEditingController controller;

  const DriverNotesCard({
    super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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

class CostSummaryCard extends StatelessWidget {
  final String ritaseLabel;
  final String totalFormatted;

  const CostSummaryCard({
    super.key,
    required this.ritaseLabel,
    required this.totalFormatted,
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
