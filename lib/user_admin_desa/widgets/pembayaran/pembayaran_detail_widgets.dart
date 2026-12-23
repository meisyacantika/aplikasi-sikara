import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';
import '../../../core/widgets/sikara_ui.dart';

class TotalBillBanner extends StatelessWidget {
  final String totalFormatted;
  final String ritaseLabel;

  const TotalBillBanner({
    super.key,
    this.totalFormatted = 'Rp 200.000',
    this.ritaseLabel = '1 Ritase',
  });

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TOTAL TAGIHAN RITUAL',
                  style: TextStyle(
                    color: SikaraColors.pillHighlight,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  totalFormatted,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$ritaseLabel Limbah Banten & Canang (850 kg)',
                  style: const TextStyle(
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

class CostBreakdownCard extends StatelessWidget {
  final String totalFormatted;
  final String ritaseLabel;

  const CostBreakdownCard({
    super.key,
    this.totalFormatted = 'Rp 200.000',
    this.ritaseLabel = '1 Ritase',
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
                '3 Pos\nItem',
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
          _BreakdownRow(
            label: 'Ritase Armada Truk Banjar ($ritaseLabel)',
            trailing: Text(
              totalFormatted,
              style: const TextStyle(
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total yang Harus Dibayar',
                  style: TextStyle(
                    color: SikaraColors.neutral,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  totalFormatted,
                  style: const TextStyle(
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

class FundingSourceCard extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const FundingSourceCard({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: sikaraCardDecoration(),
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

class VerificationCard extends StatelessWidget {
  final VoidCallback onCheckStatusTap;
  final VoidCallback onUploadProofTap;

  const VerificationCard({
    super.key,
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

class EcoImpactBanner extends StatelessWidget {
  const EcoImpactBanner({super.key});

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

class SecurityNoteFooter extends StatelessWidget {
  const SecurityNoteFooter({super.key});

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
