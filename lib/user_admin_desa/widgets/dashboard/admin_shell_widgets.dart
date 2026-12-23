import 'package:flutter/material.dart';

import '../../../core/theme/sikara_colors.dart';

class AdminTopHeaderBar extends StatelessWidget {
  final String title;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;

  const AdminTopHeaderBar({
    super.key,
    required this.title,
    required this.onNotificationTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: SikaraColors.cardSurface,
        border: Border(
          bottom: BorderSide(color: SikaraColors.borderSubtle),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: SikaraColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'SIKARA ADMIN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        color: SikaraColors.neutral,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Icon(
                      Icons.temple_hindu_outlined,
                      size: 14,
                      color: SikaraColors.secondary,
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        'Desa Adat Ubud • Banjar Taman',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: SikaraColors.neutral,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onNotificationTap,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: SikaraColors.neutral,
                    size: 25,
                  ),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 17,
                      height: 17,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: SikaraColors.danger,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '2',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: SikaraColors.secondary.withValues(alpha: 0.45),
                  width: 1.5,
                ),
              ),
              child: const CircleAvatar(
                radius: 17,
                backgroundColor: SikaraColors.tertiary,
                child: Text(
                  'JM',
                  style: TextStyle(
                    color: SikaraColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdminBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const AdminBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const _items = [
    (Icons.dashboard_rounded, Icons.dashboard_outlined, 'Dasbor'),
    (Icons.hourglass_bottom_rounded, Icons.hourglass_bottom_outlined, 'Catat'),
    (Icons.local_shipping_rounded, Icons.local_shipping_outlined, 'Pickup'),
    (Icons.account_balance_wallet_rounded, Icons.account_balance_wallet_outlined, 'Kas'),
    (Icons.groups_rounded, Icons.groups_outlined, 'Warga'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: SikaraColors.cardSurface,
        border: Border(
          top: BorderSide(color: SikaraColors.borderSubtle),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: List.generate(_items.length, (index) {
              final isSelected = index == selectedIndex;
              final item = _items[index];
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? SikaraColors.pillHighlight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSelected ? item.$1 : item.$2,
                          size: 22,
                          color: isSelected
                              ? SikaraColors.primary
                              : SikaraColors.mutedText,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.$3,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: isSelected
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: isSelected
                                ? SikaraColors.primary
                                : SikaraColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class AdminTabPlaceholder extends StatelessWidget {
  final int index;
  final VoidCallback onBackToDashboard;

  const AdminTabPlaceholder({
    super.key,
    required this.index,
    required this.onBackToDashboard,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      ('Dasbor', Icons.dashboard_rounded, 'Ringkasan operasional Banjar Taman.'),
      ('Catat', Icons.hourglass_bottom_rounded, 'Form penimbangan dan pencatatan setoran upakara krama.'),
      ('Pickup', Icons.local_shipping_outlined, 'Kelola jadwal dan pemesanan armada TPS3R.'),
      ('Kas', Icons.account_balance_wallet_outlined, 'Pantau pemasukan dan pengeluaran Kas Banjar.'),
      ('Warga', Icons.groups_outlined, 'Daftar krama aktif penyetor limbah upakara.'),
    ];
    final item = items[index];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: SikaraColors.cardSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SikaraColors.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: SikaraColors.tertiary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(item.$2, color: SikaraColors.primary, size: 30),
              ),
              const SizedBox(height: 14),
              Text(
                'Menu ${item.$1}',
                style: const TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.$3,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: SikaraColors.mutedText,
                  fontSize: 13,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: onBackToDashboard,
                style: FilledButton.styleFrom(
                  backgroundColor: SikaraColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Kembali ke Dasbor'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
